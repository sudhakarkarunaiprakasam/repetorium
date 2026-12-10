import json

import pytest
from PySide6.QtCore import Q_ARG, QMetaObject, QObject, QPointF, Qt, QUrl
from PySide6.QtQml import QQmlExpression, qmlContext
from PySide6.QtQuick import QQuickItem
from PySide6.QtTest import QTest
from test_ui import _find
from test_ui import ui as ui


def _value(obj, name):
    value = obj.property(name)
    return value.toVariant() if hasattr(value, "toVariant") else value


def _named(root, name):
    return next(obj for obj in root.findChildren(QObject) if obj.objectName() == name)


def _wait_for_map_nodes(page, qtbot):
    repeater = _named(page, "mapNodeRepeater")
    qtbot.waitUntil(lambda: _evaluate(
        repeater,
        "(() => { for (let i = 0; i < count; i++) if (!itemAt(i).item) return false;"
        " return true })()",
    ))
    return repeater


def _invoke(obj, method):
    assert QMetaObject.invokeMethod(obj, method, Qt.DirectConnection)


def _evaluate(obj, expression):
    return QQmlExpression(qmlContext(obj), obj, expression).evaluate()[0]


def _visual_items(root: QQuickItem):
    items = [root]
    for child in root.childItems():
        if isinstance(child, QQuickItem):
            items.extend(_visual_items(child))
    return items


@pytest.fixture
def case_picker(ui, monkeypatch, qtbot):
    win, backend, messages = ui
    templates = [
        {
            "id": f"case_{index}",
            "title": f"Case {index:03d}",
            "archetype": ["Pricing", "Operations", "Market entry", "Profitability"][index % 4],
            "summary": "Coffee expansion" if index == 73 else "Assess the business opportunity",
            "minutes": 25,
            "difficulty": ["beginner", "intermediate", "hard"][index % 3],
            "skillCount": index % 8 + 1,
        }
        for index in range(100)
    ]
    monkeypatch.setattr(backend.coach, "templates", lambda: templates)
    win.setProperty("page", 2)
    page = _find(win, "MockCasePage")
    _invoke(page, "refresh")
    qtbot.wait(30)
    return win, page, messages


def test_case_picker_pages_100_backend_cases(case_picker, qtbot):
    _, page, messages = case_picker
    assert len(_value(page, "templates")) == 100
    assert page.property("resultCount") == 100
    assert page.property("pageCount") == 10
    assert len([obj for obj in _visual_items(page) if obj.objectName() == "caseCard"]) == 10
    seen = []
    for index in range(10):
        assert page.property("currentPage") == index
        seen.extend(template["id"] for template in _value(page, "pagedTemplates"))
        _invoke(page, "nextPage")
    assert seen == [f"case_{index}" for index in range(100)]
    assert page.property("currentPage") == 9
    assert len(_value(page, "pagedTemplates")) == 10
    assert not _named(page, "caseNextPage").property("enabled")
    _invoke(page, "previousPage")
    assert page.property("currentPage") == 8
    qtbot.wait(30)
    assert messages == []


def test_case_search_filter_resets_page_and_empty_results(case_picker, qtbot):
    _, page, messages = case_picker
    assert _value(page, "archetypes") == [
        "All types", "Market entry", "Operations", "Pricing", "Profitability",
    ]
    _invoke(page, "nextPage")
    search = _named(page, "caseSearch")
    search.setProperty("text", "  COFFEE  ")
    _invoke(search, "textEdited")
    assert page.property("currentPage") == 0
    assert page.property("resultCount") == 1
    assert _value(page, "pagedTemplates")[0]["id"] == "case_73"
    page.setProperty("searchText", "case 073")
    assert page.property("resultCount") == 1
    page.setProperty("searchText", "pricing")
    assert page.property("resultCount") == 25
    page.setProperty("searchText", "")
    _invoke(page, "nextPage")
    combo = _named(page, "caseArchetypeFilter")
    combo.setProperty("currentIndex", 2)
    assert QMetaObject.invokeMethod(combo, "activated", Qt.DirectConnection, Q_ARG("int", 2))
    assert page.property("archetypeFilter") == "Operations"
    assert page.property("currentPage") == 0
    assert page.property("resultCount") == 25
    difficulty = _named(page, "caseDifficultyFilter")
    difficulty.setProperty("currentIndex", 1)
    assert QMetaObject.invokeMethod(
        difficulty, "activated", Qt.DirectConnection, Q_ARG("int", 1)
    )
    assert page.property("difficultyFilter") == "Beginner"
    assert page.property("resultCount") > 0
    page.setProperty("difficultyFilter", "All levels")
    page.setProperty("searchText", "coffee")
    assert page.property("resultCount") == 1
    page.setProperty("archetypeFilter", "Pricing")
    assert page.property("resultCount") == 0
    assert page.property("pageCount") == 0
    assert _value(page, "pagedTemplates") == []
    _invoke(page, "nextPage")
    _invoke(page, "previousPage")
    assert page.property("currentPage") == 0
    qtbot.wait(30)
    assert not _named(page, "casePreviousPage").property("enabled")
    assert not _named(page, "caseNextPage").property("enabled")
    assert messages == []


def test_case_picker_responsive_columns(case_picker, qtbot):
    win, page, messages = case_picker
    win.setProperty("width", 1280)
    qtbot.wait(30)
    assert page.property("pickerColumns") == 2
    win.setProperty("width", 980)
    qtbot.wait(30)
    assert page.property("pickerColumns") == 2
    grid = _named(page, "caseGrid")
    cards = [obj for obj in _visual_items(page) if obj.objectName() == "caseCard"]
    assert all(card.width() <= grid.width() for card in cards)
    assert messages == []


@pytest.mark.parametrize("size", [(980, 640), (1440, 768), (1440, 900)])
def test_case_picker_pagination_fits_without_scrolling(ui, qtbot, size):
    win, _, messages = ui
    win.setWidth(size[0])
    win.setHeight(size[1])
    win.setProperty("page", 2)
    page = _find(win, "MockCasePage")
    for _ in range(page.property("pageCount")):
        qtbot.wait(30)
        next_button = _named(page, "caseNextPage")
        bottom = next_button.mapToItem(page, QPointF(0, next_button.height())).y()
        assert bottom <= page.height()
        for card in _visual_items(page):
            if card.objectName() != "caseCard":
                continue
            assert card.height() <= 130
            for child in _visual_items(card):
                if child.property("text") is None:
                    continue
                assert child.mapToItem(card, QPointF(child.width(), child.height())).x() <= card.width()
        _invoke(page, "nextPage")
    assert messages == []


def test_hamburger_menu_navigation(ui, qtbot):
    win, _, messages = ui
    button = _named(win, "navigationMenuButton")
    logo_button = _named(win, "brandDashboardButton")
    menu = _named(win, "navigationMenu")
    button_position = button.mapToItem(win.contentItem(), QPointF(0, 0))
    assert button_position.x() + button.width() <= win.width()
    assert button_position.y() >= 8
    toolbar = _named(win, "appToolbar")
    button_in_toolbar = button.mapToItem(toolbar, QPointF(0, 0))
    assert abs(
        button_in_toolbar.y() + button.height() / 2 - toolbar.height() / 2
    ) <= 0.5
    icon = _named(button, "navigationMenuIcon")
    icon_center = icon.mapToItem(
        button, QPointF(icon.width() / 2, icon.height() / 2)
    )
    assert abs(icon_center.x() - button.width() / 2) <= 0.5
    assert abs(icon_center.y() - button.height() / 2) <= 0.5
    names = {obj.objectName() for obj in win.findChildren(QObject)}
    assert not {"menuPane", "menuToggle", "appTagline"} & names
    assert _named(win, "brandIcon").isVisible()
    assert logo_button.isEnabled()
    assert _evaluate(logo_button, "Accessible.name") == "Repetorium logo — Go to Dashboard"
    assert _named(win, "appBrandTitle").property("text") == "Repetorium"
    destinations = _value(win, "navItems")
    assert destinations == [
        "Dashboard", "Skill Map", "Library", "Settings", "About and Credits",
    ]
    page_indices = _value(win, "navPageIndices")
    assert page_indices == [0, 3, 4, 5, 6]

    for index, destination in enumerate(destinations):
        assert not menu.property("visible")
        _invoke(button, "click")
        qtbot.wait(20)
        assert menu.property("visible")
        menu_x = _evaluate(menu, "x")
        menu_width = _evaluate(menu, "width")
        assert menu_x >= win.width() - menu_width - 13
        assert menu_x + menu_width <= win.width()
        items = _named(menu, "navigationMenuItems")
        item = _evaluate(items, f"itemAt({index})")
        assert item.property("text") == destination
        if index == 0:
            assert _evaluate(menu, "background.color.toString()") == \
                _evaluate(win, "brandPalette.surface.toString()")
            assert _evaluate(item, "palette.text.toString()") == \
                _evaluate(win, "brandPalette.foreground.toString()")
            assert _evaluate(item, "palette.highlightedText.toString()") == \
                _evaluate(win, "brandPalette.accent.toString()")
        _invoke(item, "click")
        qtbot.wait(20)
        assert win.property("page") == page_indices[index]

    win.setProperty("page", 3)
    _invoke(logo_button, "click")
    assert win.property("page") == 0
    assert messages == []


def test_credits_separate_learning_software_and_project_tools(ui, qtbot):
    win, _, messages = ui
    win.setProperty("page", 6)
    qtbot.wait(30)
    sections = _named(win, "aboutCreditsSections")
    sections.setProperty("currentIndex", 1)
    qtbot.wait(30)
    page = _named(win, "creditsPage")
    sections = _named(page, "creditsSections")
    assert _value(sections, "count") == 2
    assert _named(page, "learningSoftwareTab").property("text") == "Learning Software"
    assert _named(page, "projectToolsTab").property("text") == "Project Tools"
    learning = _value(page, "learningSources")
    assert len(learning) == 6
    assert {entry["title"] for entry in learning} >= {
        "The Math Academy Way — Justin Skycak, advised by Jason Roberts",
        "Advice on Upskilling — Justin Skycak",
    }
    assert all("polymath" not in entry["title"].lower() for entry in learning)
    assert {entry["title"] for entry in _value(page, "softwareCredits")} == {
        "Python", "Qt / PySide6", "SQLite", "PyYAML", "platformdirs", "Lucide",
    }
    assert not any(obj.objectName() in ("creditsDisclaimer", "creditsReviewLimits")
                   for obj in page.findChildren(QObject))
    assert messages == []


@pytest.mark.parametrize("size", [(980, 640), (1440, 900)])
def test_about_page_describes_learning_software(ui, qtbot, size):
    win, _, messages = ui
    win.setWidth(size[0])
    win.setHeight(size[1])
    win.setProperty("page", 6)
    qtbot.wait(30)
    page = _named(win, "aboutPage")
    assert "learning from your own material" in _named(page, "aboutSummary").property("text")
    assert "prerequisite relationships" in _named(page, "aboutLearningFlow").property("text")
    assert "stored locally" in _named(page, "aboutLocalData").property("text")
    assert "MIT License" in _named(page, "aboutLicensePermission").property("text")
    assert "modify" in _named(page, "aboutLicensePermission").property("text")
    assert "without warranty" in _named(page, "aboutLicenseWarranty").property("text")
    assert "maximum extent permitted by law" in \
        _named(page, "aboutLicenseLiability").property("text")
    about_text = " ".join(
        str(obj.property("text") or "")
        for obj in _visual_items(page)
        if obj.property("text") is not None
    ).lower()
    assert not any(term in about_text for term in ("polymath", "munger", "da vinci", "davince"))
    assert page.property("contentWidth") <= page.width()
    assert messages == []


def test_library_page_offers_format_instructions_and_pack_controls(ui, qtbot):
    win, backend, messages = ui
    win.setProperty("page", 4)
    page = _find(win, "KnowledgeLibraryPage")
    qtbot.wait(30)
    steps = [_named(page, f"libraryStep{index}") for index in (1, 2, 3, 4)]
    assert [step.y() for step in steps] == sorted(step.y() for step in steps)
    assert _named(page, "libraryStep1Title").property("text") == "1. Download Skills.MD"
    assert _named(page, "libraryStep2Title").property("text") == "2. Import Packages"
    assert _named(page, "libraryStep3Title").property("text") == "3. Placement Check"
    assert _named(page, "libraryStep4Title").property("text") == "4. Manage Packages"
    for step_index in range(1, 5):
        step_info = _named(page, f"libraryStep{step_index}Info")
        step_title = _named(page, f"libraryStep{step_index}Title")
        step = _named(page, f"libraryStep{step_index}")
        title_right = step_title.mapToItem(step, 0, 0).x() + step_title.width()
        info_left = step_info.mapToItem(step, 0, 0).x()
        assert 0 < info_left - title_right < 32
    assert _named(page, "downloadContentFormatInstructions").property("text") == \
        "Download Skills.MD"
    step1_info = _named(page, "libraryStep1Info")
    assert "use any tools or workflow you prefer" in \
        _evaluate(step1_info, "ToolTip.text")
    step2_info = _named(page, "libraryStep2Info")
    assert "Skills.MD explains the supported files and required ZIP layout" in \
        _evaluate(step2_info, "ToolTip.text")
    assert "choose whether to restore it" in _evaluate(step2_info, "ToolTip.text")
    assert _named(page, "importContentPack").property("text") == "Import Package"
    assert _named(page, "contentPackDeleteList") is not None
    packs = _value(page, "packState")["packs"]
    first_pack_id = packs[0]["id"]
    info_button = next(
        item for item in _visual_items(page)
        if item.objectName() == f"contentPackInfoButton_{first_pack_id}"
    )
    assert info_button.property("text") == "Info"
    export_button = next(
        item for item in _visual_items(page)
        if item.objectName() == f"exportContentPackButton_{first_pack_id}"
    )
    assert export_button.property("text") == "Export"
    export_all_button = _named(page, "exportAllContentPacks")
    assert export_all_button.property("text") == "Export All"
    assert export_all_button.isEnabled()
    include_progress = _named(page, "includeExportProgressSnapshot")
    assert include_progress.property("checked")
    _invoke(include_progress, "click")
    assert backend.getSetting("include_export_progress_snapshot", True) is False
    _invoke(include_progress, "click")
    assert backend.getSetting("include_export_progress_snapshot", False) is True
    delete_button = next(
        item for item in _visual_items(page)
        if item.objectName() == f"deleteContentPackButton_{first_pack_id}"
    )
    export_all_right = (
        export_all_button.mapToItem(page, 0, 0).x() + export_all_button.width()
    )
    delete_right = delete_button.mapToItem(page, 0, 0).x() + delete_button.width()
    if page.property("compactPackRows"):
        assert export_all_right <= page.width()
        assert delete_right <= page.width()
    else:
        assert export_all_right == pytest.approx(delete_right)
    suffix_dialog = _named(page, "exportAllSuffixDialog")
    default_suffix = _named(suffix_dialog, "exportAllSuffix").property("text")
    assert len(default_suffix) == 10
    assert default_suffix[4] == "-" and default_suffix[7] == "-"
    progress_copy = _evaluate(step2_info, "ToolTip.text")
    assert "choose whether to restore it" in progress_copy
    assert "raw answers" in progress_copy
    assert "XP" not in progress_copy
    step3_info = _named(page, "libraryStep3Info")
    assert "Only consistent answers earn placement credit" in \
        _evaluate(step3_info, "ToolTip.text")
    step4_info = _named(page, "libraryStep4Info")
    assert "Archive completed packs" in _evaluate(step4_info, "ToolTip.text")
    assert "Delete removes content" in _evaluate(step4_info, "ToolTip.text")
    use_dialog = _named(page, "contentPackUseDialog")
    declaration = _named(use_dialog, "personalUseDeclaration")
    continue_button = _named(use_dialog, "contentPackUseContinue")
    copyright_reminder = _named(use_dialog, "contentPackCopyrightReminder").property("text")
    sharing_reminder = _named(use_dialog, "contentPackSharingReminder").property("text")
    declaration_text = _named(use_dialog, "personalUseDeclaration").property("text")
    assert "copyright, license" in copyright_reminder
    assert "original material" in copyright_reminder
    assert "review the snapshot" in sharing_reminder
    assert "use or share the selected pack(s) accordingly" in declaration_text
    assert "do not share" not in declaration_text

    for action in (_named(page, "importContentPack"), export_button, export_all_button):
        _invoke(action, "click")
        qtbot.waitUntil(lambda: use_dialog.property("visible"))
        assert not declaration.property("checked")
        assert not continue_button.property("enabled")
        declaration.setProperty("checked", True)
        assert continue_button.property("enabled")
        _invoke(_named(use_dialog, "contentPackUseCancel"), "click")
        qtbot.waitUntil(lambda: not use_dialog.property("visible"))
    placement_button = _named(page, "startPlacementCheck")
    assert placement_button.property("text") == "Start Placement Check"
    assert placement_button.isEnabled()
    _invoke(placement_button, "click")
    assert win.property("page") == 1
    qtbot.wait(30)
    practice = _find(win, "PracticePage")
    assert _value(practice, "task")["kind"] == "diagnostic"
    assert messages == []


def test_export_all_prompts_for_suffix_then_folder(ui, qtbot):
    win, _, messages = ui
    win.setProperty("page", 4)
    page = _find(win, "KnowledgeLibraryPage")
    _invoke(_named(page, "exportAllContentPacks"), "click")

    use_dialog = _named(page, "contentPackUseDialog")
    qtbot.waitUntil(lambda: use_dialog.property("visible"))
    _named(use_dialog, "personalUseDeclaration").setProperty("checked", True)
    _invoke(_named(use_dialog, "contentPackUseContinue"), "click")

    suffix_dialog = _named(page, "exportAllSuffixDialog")
    qtbot.waitUntil(lambda: suffix_dialog.property("visible"))
    suffix_field = _named(suffix_dialog, "exportAllSuffix")
    default_suffix = suffix_field.property("text")
    assert len(default_suffix) == 10
    assert default_suffix[4] == "-" and default_suffix[7] == "-"
    suffix_field.setProperty("text", "manual-export")
    _invoke(_named(suffix_dialog, "exportAllSuffixContinue"), "click")

    folder_dialog = _named(page, "exportAllLearningPacksFolderDialog")
    qtbot.waitUntil(lambda: folder_dialog.property("visible"))
    _invoke(folder_dialog, "close")
    assert messages == []


def test_content_pack_disclaimer_wraps_at_narrow_width(ui, qtbot):
    win, _, messages = ui
    win.setProperty("page", 4)
    page = _find(win, "KnowledgeLibraryPage")
    _invoke(_named(page, "importContentPack"), "click")
    dialog = _named(page, "contentPackUseDialog")
    qtbot.waitUntil(lambda: dialog.property("visible"))
    dialog.setProperty("width", 320)
    qtbot.wait(50)

    text_items = [
        _named(dialog, "contentPackCopyrightReminder"),
        _named(dialog, "contentPackSharingReminder"),
        _named(dialog, "personalUseDeclarationText"),
    ]
    for text_item in text_items:
        assert text_item.width() <= dialog.property("width")
        assert text_item.height() > 30
    assert messages == []


def test_imported_progress_snapshot_offers_restore_or_keep(ui, qtbot):
    win, _, messages = ui
    win.setProperty("page", 4)
    page = _find(win, "KnowledgeLibraryPage")
    result = {
        "ok": True,
        "message": "Imported Transfer Pack (5 skills).",
        "progressSnapshotAvailable": True,
        "progressPackId": "transfer-pack",
        "progressPackName": "Transfer Pack",
    }
    assert QMetaObject.invokeMethod(
        page,
        "handleImportResult",
        Qt.DirectConnection,
        Q_ARG("QVariant", result),
        Q_ARG("QVariant", "file:///transfer-pack.zip"),
    )
    dialog = _named(page, "progressSnapshotDialog")
    qtbot.waitUntil(lambda: dialog.property("visible"))
    explanation = _named(dialog, "progressSnapshotExplanation").property("text")
    assert "matching skills" in explanation
    assert "raw answers" in explanation
    assert "XP" not in explanation
    assert _named(dialog, "restorePackProgress").property("text") == "Restore progress"
    _invoke(_named(dialog, "keepCurrentProgress"), "click")
    qtbot.waitUntil(lambda: not dialog.property("visible"))
    assert _value(page, "pendingProgressPackId") == ""
    assert messages == []


def test_settings_can_select_multiple_packs_and_allocate_weekly_goals(
    ui, qtbot, tmp_path,
):
    import zipfile

    import yaml

    win, backend, messages = ui
    win.setProperty("page", 5)
    page = _find(win, "SettingsPage")
    compact_pack_rows = page.property("compactPackRows")
    built_in = backend.contentPackState()["packs"][0]["id"]
    source = tmp_path / "ui-extra"
    (source / "graph").mkdir(parents=True)
    (source / "library.yaml").write_text(yaml.safe_dump({
        "format": 1, "id": "ui-extra", "name": "UI Extra",
        "version": "1.0", "sources": ["Test source"],
    }), encoding="utf-8")
    (source / "graph" / "concepts.yaml").write_text(yaml.safe_dump([{
        "id": "ui.extra", "title": "UI extra", "generator": "compound_growth",
    }]), encoding="utf-8")
    archive_path = tmp_path / "ui-extra.zip"
    with zipfile.ZipFile(archive_path, "w") as archive:
        for path in source.rglob("*"):
            archive.write(path, path.relative_to(source).as_posix())
    assert backend.setPackPracticeDays(built_in, [0, 1, 2])["ok"]
    before_import = backend.contentPackState()
    existing_before_import = next(
        pack for pack in before_import["packs"] if pack["id"] == built_in
    )
    assert backend.importContentPack(QUrl.fromLocalFile(str(archive_path)).toString())["ok"]
    qtbot.wait(30)
    compact_pack_rows = page.property("compactPackRows")
    after_import = backend.contentPackState()
    imported_pack = next(pack for pack in after_import["packs"] if pack["id"] == "ui-extra")
    existing_after_import = next(
        pack for pack in after_import["packs"] if pack["id"] == built_in
    )
    assert imported_pack["selected"]
    assert imported_pack["weeklyGoal"] == 0
    assert imported_pack["practiceDays"] == []
    assert existing_after_import["weeklyGoal"] == existing_before_import["weeklyGoal"]
    assert existing_after_import["practiceDays"] == existing_before_import["practiceDays"]

    def pack_control(pack_id, control_name):
        state = backend.contentPackState()
        index = next(
            index for index, pack in enumerate(state["packs"]) if pack["id"] == pack_id
        )
        row = _evaluate(_named(page, "contentPackRepeater"), f"itemAt({index})")
        return row, _named(row, f"{control_name}_{pack_id}")

    pack_row, pack_check = pack_control(built_in, "contentPackSelection")
    extra_row, extra_check = pack_control("ui-extra", "contentPackSelection")
    assert pack_check.property("checked")
    assert extra_check.property("checked")
    no_days_button = next(
        item for item in _visual_items(extra_row)
        if item.objectName() == "contentPackPracticeDaysButton_ui-extra"
    )
    assert no_days_button.property("text") == "No days"
    _, extra_goal = pack_control("ui-extra", "contentPackWeeklyGoal")
    extra_goal.setProperty("value", 2)
    _invoke(extra_goal, "valueModified")
    qtbot.wait(30)
    pack_row, pack_check = pack_control(built_in, "contentPackSelection")
    extra_row, extra_check = pack_control("ui-extra", "contentPackSelection")
    assert pack_check.property("checked")
    assert extra_check.property("checked")
    assert next(
        pack for pack in backend.contentPackState()["packs"] if pack["id"] == "ui-extra"
    )["practiceDays"] == []
    estimated_completion = _named(extra_row, "contentPackEstimatedCompletion_ui-extra")
    original_estimate = estimated_completion.property("text")
    compact_pack_rows = original_estimate.startswith("Approx Completion Date: ")
    date_prefix = (
        "Approx Completion Date: " if compact_pack_rows
        else "UI Extra (Approx Completion Date: "
    )
    assert original_estimate.startswith(date_prefix)
    if not compact_pack_rows:
        assert original_estimate.endswith(")")
    estimated_date = original_estimate[len(date_prefix):]
    if not compact_pack_rows:
        estimated_date = estimated_date[:-1]
    assert (
        len(estimated_date) == 10
        and estimated_date[2] == "/"
        and estimated_date[5] == "/"
        and all(part.isdigit() for part in estimated_date.split("/"))
    )
    if compact_pack_rows:
        pack_title = _named(extra_row, "contentPackTitle_ui-extra")
        assert estimated_completion.mapToItem(extra_row, 0, 0).y() > \
            pack_title.mapToItem(extra_row, 0, 0).y()
    assert "importing or selecting packs does not redistribute existing goals" in \
        _named(page, "contentPackModeDescription").property("text").lower()

    days_button = next(
        item for item in _visual_items(page)
        if item.objectName() == f"contentPackPracticeDaysButton_{built_in}"
    )
    assert days_button.property("text") == "Mon, Tue, Wed"
    _invoke(days_button, "click")
    qtbot.wait(20)
    assert pack_row.property("practiceDaysPopupVisible")
    wednesday = next(
        item for item in _visual_items(win.contentItem())
        if item.objectName() == f"contentPackPracticeDay_{built_in}_2"
    )
    assert wednesday.property("checked")
    _invoke(wednesday, "click")
    qtbot.wait(20)
    assert pack_row.property("practiceDaysPopupVisible")
    tuesday = next(
        item for item in _visual_items(win.contentItem())
        if item.objectName() == f"contentPackPracticeDay_{built_in}_1"
    )
    _invoke(tuesday, "click")
    qtbot.wait(20)
    pack_state = backend.contentPackState()
    assert next(pack for pack in pack_state["packs"] if pack["id"] == built_in)[
        "practiceDays"
    ] == [0]
    assert days_button.property("text") == "Mon"

    _, pack_goal = pack_control(built_in, "contentPackWeeklyGoal")
    if compact_pack_rows:
        day_center = (
            days_button.mapToItem(pack_row, 0, 0).y() + days_button.height() / 2
        )
        assert day_center == pytest.approx(
            pack_check.mapToItem(pack_row, 0, 0).y() + pack_check.height() / 2
        )
        assert day_center == pytest.approx(
            pack_goal.mapToItem(pack_row, 0, 0).y() + pack_goal.height() / 2
        )
    else:
        assert days_button.mapToItem(pack_row, 0, 0).y() == pytest.approx(
            pack_check.mapToItem(pack_row, 0, 0).y()
        )
        assert days_button.mapToItem(pack_row, 0, 0).y() == pytest.approx(
            pack_goal.mapToItem(pack_row, 0, 0).y()
        )
    row_controls = [pack_check, pack_goal, days_button]
    row_bounds = [
        (item.mapToItem(pack_row, 0, 0).x(), item.width())
        for item in row_controls
    ]
    assert all(
        x + width <= next_x
        for (x, width), (next_x, _) in zip(row_bounds, row_bounds[1:], strict=False)
    )
    assert row_bounds[-1][0] + row_bounds[-1][1] <= pack_row.width()
    section = next(
        item for item in _visual_items(page)
        if item.objectName() == "contentPackSelectionSection"
    )
    headers = {
        item.objectName(): item
        for item in _visual_items(section)
        if item.objectName() in {
            "contentPackHeading", "contentPackDaysHeading", "contentPackWeeklyGoalHeading",
        }
    }
    assert headers["contentPackHeading"].mapToItem(section, 0, 0).x() == pytest.approx(
        pack_check.mapToItem(section, 0, 0).x()
    )
    assert headers["contentPackWeeklyGoalHeading"].mapToItem(
        section, 0, 0
    ).x() == pytest.approx(pack_goal.mapToItem(section, 0, 0).x())
    assert headers["contentPackDaysHeading"].mapToItem(section, 0, 0).x() == pytest.approx(
        days_button.mapToItem(section, 0, 0).x()
    )
    assert headers["contentPackWeeklyGoalHeading"].property("text") == "Lessons/Week"

    pack_goal.setProperty("value", 1)
    _invoke(pack_goal, "valueModified")
    qtbot.wait(20)
    state = backend.contentPackState()
    assert next(pack for pack in state["packs"] if pack["id"] == built_in)[
        "practiceDays"
    ] == [0]
    extra_row, _ = pack_control("ui-extra", "contentPackSelection")
    estimated_completion = _named(extra_row, "contentPackEstimatedCompletion_ui-extra")
    assert estimated_completion.property("text") != original_estimate
    pack_row, pack_goal = pack_control(built_in, "contentPackWeeklyGoal")
    days_button = next(
        item for item in _visual_items(page)
        if item.objectName() == f"contentPackPracticeDaysButton_{built_in}"
    )
    _invoke(days_button, "click")
    qtbot.wait(20)
    tuesday = next(
        item for item in _visual_items(win.contentItem())
        if item.objectName() == f"contentPackPracticeDay_{built_in}_1"
    )
    assert not tuesday.property("checked")
    assert not tuesday.property("enabled")

    _, pack_goal = pack_control(built_in, "contentPackWeeklyGoal")
    pack_goal.setProperty("value", 3)
    _invoke(pack_goal, "valueModified")
    qtbot.wait(20)
    goals = {
        pack["id"]: pack["weeklyGoal"]
        for pack in backend.contentPackState()["packs"] if pack["selected"]
    }
    assert goals == {built_in: 3, "ui-extra": 2}

    extra_progress = backend.tutor.states["ui.extra"]
    extra_progress.status = "mastered"
    extra_progress.due = backend.tutor.clock() - 1
    backend.tutor.store.save_states([extra_progress])
    backend.progressChanged.emit()
    qtbot.wait(20)
    extra_row, _ = pack_control("ui-extra", "contentPackSelection")
    estimated_completion = _named(extra_row, "contentPackEstimatedCompletion_ui-extra")
    assert estimated_completion.property("text") == (
        "Complete" if compact_pack_rows else "UI Extra (Complete)"
    )

    win.setProperty("page", 4)
    qtbot.wait(30)
    library_page = _find(win, "KnowledgeLibraryPage")
    assert not any(
        item.objectName() == "activeContentPack"
        for item in _visual_items(library_page)
    )

    win.setProperty("page", 5)
    qtbot.wait(20)
    total_goal = _named(page, "lessonsPerWeekGoalSetting")
    total_goal.setProperty("value", 8)
    _invoke(total_goal, "valueModified")
    qtbot.wait(20)
    assert sum(
        pack["weeklyGoal"] for pack in backend.contentPackState()["packs"]
        if pack["selected"]
    ) == 8

    extra_row, extra_check = pack_control("ui-extra", "contentPackSelection")
    _invoke(extra_check, "click")
    qtbot.wait(20)
    state = backend.contentPackState()
    assert state["selectedPackIds"] == [built_in]
    assert state["packs"][0]["weeklyGoal"] == 5
    assert backend.tutor.select_task("review").skill_ids == ["ui.extra"]

    _, pack_goal = pack_control(built_in, "contentPackWeeklyGoal")
    assert pack_goal.isEnabled()
    pack_goal.setProperty("value", 0)
    _invoke(pack_goal, "valueModified")
    qtbot.wait(20)
    assert next(
        pack for pack in backend.contentPackState()["packs"]
        if pack["id"] == built_in
    )["weeklyGoal"] == 0
    assert backend.tutor.select_task("review").skill_ids == ["ui.extra"]

    _, pack_goal = pack_control(built_in, "contentPackWeeklyGoal")
    pack_goal.setProperty("value", 8)
    _invoke(pack_goal, "valueModified")
    qtbot.wait(20)

    pack_row, pack_check = pack_control(built_in, "contentPackSelection")
    _invoke(pack_check, "click")
    qtbot.wait(20)
    assert backend.contentPackState()["selectedPackIds"] == []
    assert backend.dashboard()["learningPlan"] == []
    assert backend.dashboard()["dueCount"] == 1

    _, archive_button = pack_control("ui-extra", "contentPackArchiveButton")
    assert archive_button.property("enabled")
    _invoke(archive_button, "click")
    qtbot.wait(20)
    archived_pack = next(
        pack for pack in backend.contentPackState()["packs"]
        if pack["id"] == "ui-extra"
    )
    assert archived_pack["archived"]
    assert backend.dashboard()["dueCount"] == 1

    _, archive_button = pack_control("ui-extra", "contentPackArchiveButton")
    _invoke(archive_button, "click")
    qtbot.wait(20)
    assert not next(
        pack for pack in backend.contentPackState()["packs"]
        if pack["id"] == "ui-extra"
    )["archived"]
    assert messages == []


def test_weekly_lesson_goal_defaults_to_five_lessons(ui, qtbot):
    win, backend, messages = ui
    assert backend.dashboard()["weeklyLessonGoal"] == 5

    win.setProperty("page", 5)
    qtbot.wait(30)
    setting = _named(win, "lessonsPerWeekGoalSetting")
    assert setting.property("value") == 5
    setting.setProperty("value", 8)
    _invoke(setting, "valueModified")
    assert backend.dashboard()["weeklyLessonGoal"] == 8
    errors = []
    backend.errorOccurred.connect(errors.append)
    backend.setSetting("lessons_per_week_goal", 0)
    assert errors == ["The lessons per week goal must be an integer from 1 to 50."]
    assert backend.getSetting("lessons_per_week_goal", 5) == 8
    assert messages == []


def test_content_library_lists_imported_pack_delete_action(ui, qtbot, tmp_path, monkeypatch):
    import zipfile

    import yaml

    win, backend, messages = ui
    pack_dir = tmp_path / "pack"
    (pack_dir / "graph").mkdir(parents=True)
    (pack_dir / "library.yaml").write_text(yaml.safe_dump({
        "format": 1, "id": "ui-removable", "name": "UI Removable", "version": "1",
        "sources": ["Test source"],
    }), encoding="utf-8")
    info_document = (
        "# UI Removable\n\nPurpose: retain the pack's learning intent.\n\n"
        + "\n\n".join(f"Section {index}: pack details." for index in range(80))
    )
    (pack_dir / "INFO.md").write_text(info_document, encoding="utf-8")
    sample_skills = [
        {
            "id": "ui.removable" if index == 0 else f"ui.removable-{index}",
            "title": f"Removable skill {index + 1}",
            "generator": "unit_rates",
            "lesson": [f"Lesson preview {index + 1}."],
        }
        for index in range(6)
    ]
    (pack_dir / "graph" / "test.yaml").write_text(
        yaml.safe_dump(sample_skills), encoding="utf-8"
    )
    archive_path = tmp_path / "ui-removable.zip"
    with zipfile.ZipFile(archive_path, "w") as archive:
        for path in pack_dir.rglob("*"):
            archive.write(path, path.relative_to(pack_dir).as_posix())
    assert backend.importContentPack(QUrl.fromLocalFile(str(archive_path)).toString())["ok"]
    win.setProperty("page", 4)
    page = _find(win, "KnowledgeLibraryPage")
    qtbot.wait(20)
    packs = _value(page, "packState")["packs"]
    pack_index = next(index for index, pack in enumerate(packs)
                      if pack["id"] == "ui-removable")
    row_name = f"contentPackRow_{packs[pack_index]['id']}"
    row = next(item for item in _visual_items(page) if item.objectName() == row_name)
    row_children = _visual_items(row)
    package_name = next(item for item in row_children
                        if item.objectName() == "contentPackName_ui-removable")
    assert package_name.property("text") == "UI Removable"
    delete_button = next(item for item in row_children
                         if item.objectName() == "deleteContentPackButton_ui-removable")
    export_button = next(item for item in row_children
                         if item.objectName() == "exportContentPackButton_ui-removable")
    archive_button = next(item for item in row_children
                          if item.objectName() == "archiveContentPackButton_ui-removable")
    audit_button = next(item for item in row_children
                        if item.objectName() == "auditContentPackButton_ui-removable")
    rename_button = next(item for item in row_children
                         if item.objectName() == "renameContentPackButton_ui-removable")
    info_button = next(item for item in row_children
                       if item.objectName() == "contentPackInfoButton_ui-removable")
    assert info_button.property("text") == "Info"
    assert archive_button.property("text") == "Archive"
    assert not archive_button.isEnabled()
    assert audit_button.property("text") == "Audit"
    _invoke(audit_button, "click")
    audit_dialog = _named(page, "contentPackAuditDialog")
    qtbot.waitUntil(lambda: audit_dialog.property("visible"))
    qtbot.wait(30)
    assert _named(audit_dialog, "contentPackAuditSummary").property("text") == (
        "Random sample: 5 of 6 lessons. This preview does not change progress or your lesson plan."
    )
    audit_pages = _named(audit_dialog, "contentPackAuditPages")
    first_audit_page = _evaluate(audit_pages, "itemAt(0)")
    second_audit_page = _evaluate(audit_pages, "itemAt(1)")
    assert first_audit_page.property("checked")
    assert _evaluate(audit_pages, "itemAt(4)") is not None
    close_audit = _named(audit_dialog, "closeContentPackAudit")
    navigation = _named(audit_dialog, "contentPackAuditNavigation")
    first_center_y = (
        first_audit_page.mapToItem(navigation, 0, 0).y() + first_audit_page.height() / 2
    )
    close_center_y = (
        close_audit.mapToItem(navigation, 0, 0).y() + close_audit.height() / 2
    )
    assert first_center_y == pytest.approx(close_center_y)
    title = _named(audit_dialog, "contentPackAuditLessonTitle")
    first_title = title.property("text")
    _invoke(second_audit_page, "click")
    assert second_audit_page.property("checked")
    assert title.property("text") != first_title
    assert _named(audit_dialog, "contentPackAuditLessonBlocks").property("count") == 1
    _invoke(audit_dialog, "close")
    _invoke(info_button, "click")
    info_dialog = _named(page, "contentPackInfoDialog")
    qtbot.waitUntil(lambda: info_dialog.property("visible"))
    assert "Purpose: retain the pack's learning intent." in \
        _named(info_dialog, "contentPackInfoDocument").property("text")
    info_document_item = _named(info_dialog, "contentPackInfoDocument")
    assert _evaluate(info_document_item, "textFormat === Text.MarkdownText")
    info_scroll = _named(info_dialog, "contentPackInfoScroll")
    qtbot.waitUntil(lambda: info_scroll.property("contentHeight") > info_scroll.height())
    _invoke(info_dialog, "close")
    removable_states = [
        state for skill_id, state in backend.tutor.states.items()
        if backend.tutor.graph.skill_pack_ids[skill_id] == "ui-removable"
    ]
    for state in removable_states:
        state.status = "mastered"
    backend.tutor.store.save_states(removable_states)
    backend.contentPacksChanged.emit()
    qtbot.wait(20)
    row = next(item for item in _visual_items(page)
               if item.objectName() == "contentPackRow_ui-removable")
    row_children = _visual_items(row)
    info_button = next(item for item in row_children
                       if item.objectName() == "contentPackInfoButton_ui-removable")
    rename_button = next(item for item in row_children
                         if item.objectName() == "renameContentPackButton_ui-removable")
    export_button = next(item for item in row_children
                         if item.objectName() == "exportContentPackButton_ui-removable")
    archive_button = next(item for item in row_children
                          if item.objectName() == "archiveContentPackButton_ui-removable")
    delete_button = next(item for item in row_children
                         if item.objectName() == "deleteContentPackButton_ui-removable")
    assert archive_button.isEnabled()
    _invoke(archive_button, "click")
    qtbot.wait(20)
    assert next(
        pack for pack in backend.contentPackState()["packs"]
        if pack["id"] == "ui-removable"
    )["archived"]
    row = next(item for item in _visual_items(page)
               if item.objectName() == "contentPackRow_ui-removable")
    row_children = _visual_items(row)
    info_button = next(item for item in row_children
                       if item.objectName() == "contentPackInfoButton_ui-removable")
    rename_button = next(item for item in row_children
                         if item.objectName() == "renameContentPackButton_ui-removable")
    export_button = next(item for item in row_children
                         if item.objectName() == "exportContentPackButton_ui-removable")
    archive_button = next(item for item in row_children
                          if item.objectName() == "archiveContentPackButton_ui-removable")
    audit_button = next(item for item in row_children
                        if item.objectName() == "auditContentPackButton_ui-removable")
    delete_button = next(item for item in row_children
                         if item.objectName() == "deleteContentPackButton_ui-removable")
    button_positions = [
        (
            button.mapToItem(row, 0, 0).x(),
            button.mapToItem(row, 0, 0).y(),
            button.width(),
            button.height(),
        )
        for button in (
            info_button, audit_button, rename_button, export_button, archive_button,
            delete_button,
        )
    ]
    if page.property("compactPackRows"):
        centers = [y + height / 2 for _, y, _, height in button_positions]
        assert centers[0] == pytest.approx(centers[1])
        assert centers[1] == pytest.approx(centers[2])
        assert centers[3] == pytest.approx(centers[4])
        assert centers[4] == pytest.approx(centers[5])
        assert button_positions[3][1] > button_positions[2][1]
        assert all(x + width <= row.width() for x, _, width, _ in button_positions)
    else:
        assert [x for x, _, _, _ in button_positions] == sorted(
            x for x, _, _, _ in button_positions
        )
    assert archive_button.property("text") == "Unarchive"
    assert export_button.property("text") == "Export"
    assert _evaluate(delete_button, "background.color.toString()") == \
        _evaluate(page, "brandPalette.dangerSurface.toString()")
    assert _evaluate(delete_button, "contentItem.color.toString()") == \
        _evaluate(page, "brandPalette.onStatus.toString()")
    assert delete_button.isEnabled()
    assert delete_button.isVisible()
    assert delete_button.property("text") == "Delete"
    _invoke(delete_button, "click")
    dialog = _named(page, "deleteContentPackDialog")
    qtbot.waitUntil(lambda: dialog.property("visible"))
    assert "UI Removable" in _named(dialog, "deleteContentPackConfirmation").property("text")
    _invoke(dialog, "reject")

    assert rename_button.property("text") == "Rename"
    _invoke(rename_button, "click")
    rename_dialog = _named(page, "renameContentPackDialog")
    qtbot.waitUntil(lambda: rename_dialog.property("visible"))
    name_field = _named(rename_dialog, "renameContentPackName")
    assert name_field.property("text") == "UI Removable"
    name_field.setProperty("text", "Short name")
    _invoke(_named(rename_dialog, "saveRenameContentPack"), "click")
    qtbot.waitUntil(lambda: not rename_dialog.property("visible"))
    renamed_pack = next(pack for pack in _value(page, "packState")["packs"]
                        if pack["id"] == "ui-removable")
    assert renamed_pack["name"] == "Short name"
    assert backend.tutor.graph.skill_pack_names["ui.removable"] == "Short name"
    assert messages == []


def test_duplicate_pack_import_prompts_suffixes_for_both_packs(ui, qtbot, tmp_path):
    import zipfile

    import yaml

    win, backend, messages = ui

    def make_pack(pack_id, skill_id, output):
        source = tmp_path / f"{pack_id}-{skill_id.replace('.', '-')}"
        (source / "graph").mkdir(parents=True)
        (source / "library.yaml").write_text(yaml.safe_dump({
            "format": 1, "id": pack_id, "name": "Shared Learning Pack",
            "version": "1", "sources": ["Test source"],
        }), encoding="utf-8")
        (source / "graph" / "concepts.yaml").write_text(yaml.safe_dump([{
            "id": skill_id, "title": "A learning skill", "generator": "compound_growth",
        }]), encoding="utf-8")
        with zipfile.ZipFile(output, "w") as archive:
            for path in source.rglob("*"):
                archive.write(path, path.relative_to(source).as_posix())
        return output

    old_archive = make_pack("shared-pack", "old.skill", tmp_path / "old.zip")
    new_archive = make_pack("shared-pack", "new.skill", tmp_path / "new.zip")
    assert backend.importContentPack(QUrl.fromLocalFile(str(old_archive)).toString())["ok"]
    duplicate = backend.importContentPack(QUrl.fromLocalFile(str(new_archive)).toString())
    assert duplicate["duplicate"]

    win.setProperty("page", 4)
    qtbot.wait(30)
    page = _find(win, "KnowledgeLibraryPage")
    assert page is not None
    assert QMetaObject.invokeMethod(
        page,
        "handleImportResult",
        Qt.DirectConnection,
        Q_ARG("QVariant", duplicate),
        Q_ARG("QVariant", QUrl.fromLocalFile(str(new_archive)).toString()),
    )
    dialog = _named(page, "renameDuplicatePackDialog")
    qtbot.waitUntil(lambda: dialog.property("visible"))
    assert _named(dialog, "existingPackSuffix").property("text") == " (existing)"
    assert _named(dialog, "incomingPackSuffix").property("text") == " (new)"
    _named(dialog, "existingPackSuffix").setProperty("text", " (previous)")
    _named(dialog, "incomingPackSuffix").setProperty("text", " (updated)")
    _invoke(_named(dialog, "duplicatePackRenameImport"), "click")
    qtbot.wait(30)

    packs = {pack["id"]: pack["name"] for pack in backend.contentPackState()["packs"]}
    assert packs["shared-pack"] == "Shared Learning Pack (previous)"
    assert packs["shared-pack-2"] == "Shared Learning Pack (updated)"
    assert messages == []


def test_deleting_last_pack_leaves_importable_empty_library(ui, qtbot):
    win, backend, messages = ui
    built_in = backend.contentPackState()["packs"][0]["id"]

    assert backend.deleteContentPack(built_in)["ok"]
    qtbot.wait(20)
    assert backend.contentPackState()["mode"] == "none"
    assert backend.tutor.graph.skills == {}

    win.setProperty("page", 5)
    settings = _find(win, "SettingsPage")
    assert "No content packs are installed" in \
        _named(settings, "contentPackModeDescription").property("text")
    assert _named(settings, "contentPackSelectionSection") is not None

    win.setProperty("page", 4)
    library = _find(win, "KnowledgeLibraryPage")
    assert _named(library, "importContentPack").isEnabled()
    assert not any(
        item.objectName().startswith("exportContentPackButton_")
        for item in _visual_items(library)
    )
    assert messages == []


def test_map_reflection_saves_and_restores_for_each_concept(ui, qtbot):
    win, backend, messages = ui
    win.setProperty("page", 3)
    page = _find(win, "KnowledgeMapPage")
    nodes = backend.knowledgeMap()["nodes"]
    first, second = nodes[:2]
    page.setProperty("selected", first)
    qtbot.wait(30)
    notes = _named(page, "mapReflectionNotes")
    notes.setProperty("text", "My explanation and where the analogy fails.")
    _invoke(_named(page, "saveMapReflection"), "click")
    assert backend.learningReflection(first["id"]) == "My explanation and where the analogy fails."
    page.setProperty("selected", second)
    assert notes.property("text") == ""
    page.setProperty("selected", first)
    assert notes.property("text") == "My explanation and where the analogy fails."
    assert backend.tutor.store.xp_total() == 0
    assert messages == []


@pytest.mark.parametrize("size", [(760, 640), (980, 640), (1440, 900)])
def test_credits_sections_render_and_scroll_at_supported_sizes(ui, qtbot, size):
    win, _, messages = ui
    win.setWidth(size[0])
    win.setHeight(size[1])
    win.setProperty("page", 6)
    qtbot.wait(30)
    _named(win, "aboutCreditsSections").setProperty("currentIndex", 1)
    qtbot.wait(30)
    page = _named(win, "creditsPage")
    sections = _named(page, "creditsSections")
    for index in (0, 1):
        sections.setProperty("currentIndex", index)
        qtbot.wait(30)
        credits = [obj for obj in _visual_items(page) if obj.objectName() == "researchCredit"]
        tools = [obj for obj in _visual_items(page) if obj.objectName() == "toolCredit"]
        assert len(credits) == (6 if index == 0 else 0)
        heading = _named(page, "creditsSectionHeading")
        assert heading.isVisible()
        assert heading.property("text") == (
            "Learning Research" if index == 0 else "Software and Icons"
        )
        assert len(tools) == (6 if index == 1 else 0)
        for item in credits:
            assert item.width() <= page.width() - 48
            for child in _visual_items(item):
                if child.property("text") is not None:
                    assert child.property("contentHeight") <= child.height()
        if index == 0:
            summary = _named(page, "creditsAlgorithmSummary").property("text").lower()
            assert "prerequisite relationships" in summary
            assert "do not guarantee long-term retention" in summary
            assert "polymath" not in summary
        else:
            assert not _named(page, "creditsAlgorithmSummary").isVisible()
        assert page.property("contentWidth") <= page.width()
    assert messages == []

@pytest.mark.parametrize("size", [(980, 640), (1440, 900)])
def test_settings_reset_button_has_padding_and_right_margin(ui, qtbot, size):
    win, _, messages = ui
    win.setWidth(size[0])
    win.setHeight(size[1])
    win.setProperty("page", 5)
    qtbot.wait(30)
    page = _find(win, "SettingsPage")
    button = _named(page, "resetProgressButton")
    right = button.mapToItem(page, QPointF(button.width(), 0)).x()
    assert page.width() - right == pytest.approx(32)
    assert button.property("leftPadding") >= 20
    assert button.property("rightPadding") >= 20
    assert messages == []


@pytest.fixture
def knowledge_map(ui, monkeypatch, qtbot):
    win, backend, messages = ui
    nodes = [
        {
            "id": f"skill_{index}",
            "title": "Target synthesis" if index == 3 else f"Foundation {index}",
            "category": "synthesis" if index == 3 else "math",
            "depth": min(index, 3),
            "status": "available",
            "reps": 7,
            "dueInDays": 2,
            "prerequisites": [{"id": f"skill_{index - 1}", "title": f"Foundation {index - 1}"}]
            if 0 < index < 4 else [],
            "guide": {},
            "lesson": {},
            "definition": "A clear recommendation supported by evidence.",
            "cases": [
                {"id": f"case_{case}", "title": f"Related case {case}", "archetype": "Pricing"}
                for case in range(30)
            ] if index == 3 else [],
        }
        for index in range(80)
    ]
    edges = [{"from": f"skill_{index}", "to": f"skill_{index + 1}"} for index in range(3)]
    edges.append({"from": "skill_0", "to": "skill_79"})
    monkeypatch.setattr(backend.tutor, "knowledge_map", lambda: {"nodes": nodes, "edges": edges})
    win.setProperty("page", 3)
    page = _find(win, "KnowledgeMapPage")
    _invoke(page, "refresh")
    qtbot.wait(30)
    return page, nodes, messages


def test_small_map_nodes_load_immediately(knowledge_map):
    page, _, messages = knowledge_map
    nodes = [
        {
            "id": f"small_skill_{index}",
            "title": f"Skill {index}",
            "category": "Finance",
            "status": "available",
            "prerequisites": [],
        }
        for index in range(12)
    ]
    page.setProperty("graph", {"nodes": nodes, "edges": []})
    repeater = _named(page, "mapNodeRepeater")
    assert _evaluate(repeater, "count") == len(nodes)
    assert _evaluate(
        repeater,
        "(() => { for (let i = 0; i < count; i++) if (!itemAt(i).item) return false;"
        " return true })()",
    )
    assert messages == []


def test_map_search_highlights_without_hiding_skills(knowledge_map, qtbot):
    page, _, messages = knowledge_map
    assert len(_value(page, "graph")["nodes"]) == 80
    assert page.property("matchCount") == 80
    page.setProperty("categoryFilter", "synthesis")
    assert page.property("matchCount") == 1
    assert page.property("contextCount") == 3
    assert [node["id"] for node in _value(page, "visibleNodes")] == [f"skill_{index}" for index in range(4)]
    assert len(_value(page, "visibleEdges")) == 3
    page.setProperty("searchText", "  TARGET  ")
    assert page.property("matchCount") == 1
    assert page.property("contextCount") == 3
    page.setProperty("categoryFilter", "All categories")
    assert len(_value(page, "visibleNodes")) == 80
    _wait_for_map_nodes(page, qtbot)
    assert len([obj for obj in _visual_items(page) if obj.objectName() == "skillNode"]) == 80
    page.setProperty("searchText", "absent skill")
    assert page.property("matchCount") == 0
    assert len(_value(page, "visibleNodes")) == 80
    assert len(_value(page, "visibleEdges")) == 4
    qtbot.wait(30)
    assert messages == []


def test_map_search_shows_prerequisite_path_and_skill_details(knowledge_map, qtbot):
    page, nodes, messages = knowledge_map
    page.setProperty("searchText", "target")
    qtbot.wait(30)
    _wait_for_map_nodes(page, qtbot)
    assert [node["id"] for node in _value(page, "matchingNodes")] == ["skill_3"]
    cards = [obj for obj in _visual_items(page) if obj.objectName() == "skillNode"]
    assert len(cards) == len(nodes)
    assert page.property("contextCount") == 0
    target_card = next(
        card for card in cards if _value(card, "skillData")["id"] == "skill_3"
    )
    assert target_card.property("searchMatch")
    assert target_card.property("opacity") == 1
    other_card = next(card for card in cards if _value(card, "skillData")["id"] == "skill_0")
    assert not other_card.property("searchMatch")
    assert other_card.property("opacity") == pytest.approx(0.2)
    _invoke(target_card, "click")
    assert _value(page, "selected")["id"] == "skill_3"
    assert _named(page, "mapResultCount").property("text").startswith(
        "Skill connections from Target synthesis"
    )
    assert page.findChild(QObject, "mapSkillDetails") is None

    reset = _named(page, "mapClearFilters")
    assert reset.property("enabled")
    _invoke(reset, "click")
    qtbot.wait(60)
    assert page.property("searchText") == ""
    assert len(_value(page, "visibleNodes")) == len(nodes)
    assert not reset.property("enabled")
    assert messages == []


def test_map_progress_summary_and_next_skill(knowledge_map, qtbot):
    page, nodes, messages = knowledge_map
    nodes[0]["status"] = "mastered"
    nodes[1]["status"] = "due"
    nodes[2]["status"] = "learning"
    page.setProperty("graph", {"nodes": nodes, "edges": _value(page, "graph")["edges"]})
    qtbot.wait(30)

    assert page.property("completedCount") == 2
    assert page.property("overallProgress") == 3
    assert _value(page, "statusCounts") == {
        "mastered": 1, "due": 1, "learning": 1, "available": 77, "locked": 0
    }
    assert _named(page, "mapMasterySummary").property("text") == (
        "2 / 80 learned (1 due for review, 3%)"
    )
    next_skill = _named(page, "mapNextSkill")
    assert next_skill.property("text") == "Review: Foundation 1"
    _invoke(next_skill, "click")
    assert _value(page, "selected")["id"] == "skill_1"
    assert _named(page, "mapResultCount").property("text").startswith(
        "Skill connections from Foundation 1"
    )

    target = nodes[3]
    page.setProperty("selected", target)
    assert _named(page, "mapResultCount").property("text").startswith(
        "Skill connections from Target synthesis"
    )
    assert len(nodes) == 80
    assert messages == []


@pytest.mark.parametrize("theme", ["sea-glass", "ivory", "terminal", "aurora", "paper"])
def test_map_highlights_selected_connected_and_faded_skills(
    knowledge_map, qtbot, theme
):
    page, nodes, messages = knowledge_map
    _wait_for_map_nodes(page, qtbot)
    page.window().setProperty("theme", theme)
    qtbot.wait(20)
    nodes[4]["prerequisites"] = [{"id": "skill_3", "title": "Target synthesis"}]
    edges = _value(page, "graph")["edges"] + [{"from": "skill_3", "to": "skill_4"}]
    page.setProperty("graph", {"nodes": nodes, "edges": edges})
    _wait_for_map_nodes(page, qtbot)

    page.setProperty("selected", nodes[3])
    node_items = _named(page, "mapNodeRepeater")
    selected = _evaluate(node_items, "itemAt(3).item")
    connected = _evaluate(node_items, "itemAt(4).item")
    faded = _evaluate(node_items, "itemAt(1).item")
    assert selected.property("relationLevel") == "selected"
    assert connected.property("relationLevel") == "connected"
    assert faded.property("relationLevel") == ""
    assert selected.property("opacity") == 1
    assert connected.property("opacity") == 1
    assert faded.property("opacity") == pytest.approx(0.18)
    assert "Connected skill" in _evaluate(connected, "Accessible.name")
    assert _evaluate(selected, "background.color.toString()") == _evaluate(
        page, "brandPalette.primary.toString()"
    )
    assert _evaluate(connected, "background.color.toString()") == _evaluate(
        page, "brandPalette.controlSurface.toString()"
    )
    assert _evaluate(_named(selected, "skillNodeTitle"), "color.toString()") == _evaluate(
        page, "brandPalette.onPrimary.toString()"
    )
    assert _evaluate(_named(connected, "skillNodeTitle"), "color.toString()") == _evaluate(
        page, "brandPalette.foreground.toString()"
    )
    for node in (selected, connected):
        assert node.findChild(QObject, "skillStatusDot") is None
    assert _value(page, "displayedEdges") == [
        {"from": "skill_2", "to": "skill_3", "kind": "prerequisite"},
        {"from": "skill_3", "to": "skill_4", "kind": "prerequisite"},
    ]
    assert page.findChild(QObject, "mapRelationLegendRepeater") is None
    assert page.findChild(QObject, "mapSkillDetails") is None
    assert page.findChild(QObject, "mapSkillPrerequisites") is None
    assert page.findChild(QObject, "mapSkillUnlocks") is None

    _invoke(selected, "click")
    assert _value(page, "selected") is None
    assert faded.property("opacity") == 1
    assert messages == []


def test_map_nodes_have_accessible_names_and_keyboard_navigation(knowledge_map, qtbot):
    page, nodes, messages = knowledge_map
    win = page.window()
    repeater = _wait_for_map_nodes(page, qtbot)
    first_node = _evaluate(repeater, "itemAt(0).item")
    assert first_node is not None
    assert _evaluate(first_node, "Accessible.name") == _evaluate(
        page, "accessibleSkillName(graph.nodes[0])"
    )
    assert not _evaluate(first_node, "ToolTip.visible")
    assert first_node.property("activeFocusOnTab")

    _evaluate(first_node, "forceActiveFocus()")
    assert first_node.hasActiveFocus()
    QTest.keyClick(win, Qt.Key_Right)
    qtbot.wait(20)
    second_node = _evaluate(repeater, "itemAt(1).item")
    assert second_node.hasActiveFocus()
    assert len(nodes) == 80
    assert messages == []


def test_map_fit_hides_connections_until_zoomed_in(knowledge_map):
    page, _, messages = knowledge_map
    page.fitGraph()
    assert _value(page, "displayedEdges") == []
    page.setProperty("zoom", page.property("connectionRevealZoom") + 0.1)
    assert len(_value(page, "displayedEdges")) == len(_value(page, "visibleEdges"))
    assert messages == []


def test_map_can_zoom_to_a_selected_region(knowledge_map):
    page, _, messages = knowledge_map
    initial_zoom = page.property("zoom")
    viewport = _named(page, "mapViewport")
    start = viewport.mapToScene(QPointF(100, 100)).toPoint()
    end = viewport.mapToScene(QPointF(250, 220)).toPoint()
    QTest.mousePress(page.window(), Qt.LeftButton, Qt.ShiftModifier, start)
    QTest.mouseMove(page.window(), end, 20)
    QTest.mouseRelease(page.window(), Qt.LeftButton, Qt.ShiftModifier, end)
    assert page.property("zoom") > initial_zoom
    assert not page.property("autoFit")
    assert not page.property("boxZooming")
    assert messages == []


def test_map_shows_all_skills_across_many_strands(knowledge_map, qtbot):
    page, _, messages = knowledge_map
    count = 160
    nodes = [
        {
            "id": f"skill_{index}",
            "title": f"Skill {index}",
            "category": f"strand_{index % 32}",
            "status": "available",
            "prerequisites": [],
        }
        for index in range(count)
    ]
    page.setProperty("graph", {"nodes": nodes, "edges": []})
    qtbot.wait(30)
    _wait_for_map_nodes(page, qtbot)

    assert page.property("matchCount") == count
    assert _value(page, "statusCounts")["available"] == count
    assert len(_value(page, "visibleNodes")) == count
    assert len([obj for obj in _visual_items(page) if obj.objectName() == "skillNode"]) == count
    assert messages == []


def test_large_map_uses_more_columns_to_improve_fit(knowledge_map, qtbot):
    page, _, messages = knowledge_map
    count = 620
    nodes = [
        {
            "id": f"large_skill_{index}",
            "title": f"Finance skill {index}",
            "category": f"strand_{index % 32}",
            "status": "available",
            "prerequisites": [],
        }
        for index in range(count)
    ]
    edges = [
        {"from": f"large_skill_{index}", "to": f"large_skill_{index + 64}"}
        for index in range(count - 64)
        if index % 32 == (index + 64) % 32
    ]
    page.setProperty("graph", {"nodes": nodes, "edges": edges})
    qtbot.wait(30)

    columns = page.property("gridColumns")
    assert columns > 10
    assert columns <= 32
    strand_vertical_span = float(_evaluate(
        page,
        "JSON.stringify((() => { const ys = visibleNodes"
        ".filter(node => node.category === 'strand_0')"
        ".map(node => positions[node.id].y); return Math.max(...ys) - Math.min(...ys) })())",
    ))
    assert strand_vertical_span < page.property("nodeCardHeight") * 2

    no_overlaps = json.loads(_evaluate(
        page,
        "JSON.stringify((() => { const points = visibleNodes.map(node => positions[node.id]);"
        " for (let i = 0; i < points.length; i++) for (let j = i + 1; j < points.length; j++)"
        " if (Math.abs(points[i].x - points[j].x) < nodeCardWidth"
        " && Math.abs(points[i].y - points[j].y) < nodeCardHeight) return false;"
        " return true })())",
    ))
    assert no_overlaps

    layout_key = page.property("visibleLayoutKey")
    page.setProperty("searchText", "Finance skill 619")
    assert page.property("matchCount") == 1
    assert len(_value(page, "visibleNodes")) == count
    assert page.property("visibleLayoutKey") == layout_key

    page.fitGraph()
    old_width = 48 + 10 * page.property("nodeCardWidth") + 9 * page.property("nodeColumnGap")
    old_rows = (count + 9) // 10
    old_height = 48 + old_rows * page.property("nodeCardHeight") \
        + (old_rows - 1) * page.property("nodeRowGap")
    viewport = _named(page, "mapViewport")
    old_fit_zoom = min(
        1,
        (viewport.width() - 32) / old_width,
        (viewport.height() - 32) / old_height,
    )
    assert page.property("zoom") > old_fit_zoom
    assert len(_value(page, "visibleNodes")) == count
    assert messages == []


def test_map_uses_prerequisites_without_concept_links(ui, qtbot):
    win, backend, messages = ui
    win.setProperty("page", 3)
    page = _find(win, "KnowledgeMapPage")
    page.setProperty("domainFilter", "quantitative")
    matches = _value(page, "matchingNodes")
    assert matches
    assert all("quantitative" in node["domains"] for node in matches)
    page.setProperty("searchText", "base rate")
    assert page.property("matchCount") == 1
    visible = {node["id"] for node in _value(page, "visibleNodes")}
    assert "sample.related" not in visible
    assert all(edge.get("kind") in (None, "prerequisite")
               for edge in _value(page, "visibleEdges"))
    node = next(node for node in backend.knowledgeMap()["nodes"] if node["id"] == "sample.root")
    page.setProperty("selected", node)
    qtbot.wait(30)
    _invoke(_named(page, "mapOpenLesson"), "click")
    qtbot.wait(30)
    dialog = _named(page, "mapLessonDialog")
    assert dialog.property("visible")
    texts = [obj.property("text") for obj in _visual_items(_named(page, "mapLessonDialogScroll"))]
    assert node["connections"][0]["note"] not in texts
    assert page.findChild(QObject, "mapShowConnections") is None
    assert page.findChild(QObject, "mapConnectedConceptsTitle") is None
    assert page.property("domainFilter") == "quantitative"
    assert messages == []


def test_map_open_lesson_dialog_scrolls_and_preserves_stats(knowledge_map, qtbot):
    page, nodes, messages = knowledge_map
    viewport = _named(page, "mapViewport")
    qtbot.wait(60)
    expected_width = page.width() - 32
    assert viewport.width() == expected_width
    page.setProperty("selected", nodes[3])
    qtbot.wait(60)
    assert viewport.width() == expected_width
    assert _evaluate(_named(page, "mapLessonContentBlocks"), "count") == 0
    open_lesson = _named(page, "mapOpenLesson")
    assert open_lesson.property("enabled")
    assert not _named(page, "mapLessonDialog").property("visible")
    _invoke(open_lesson, "click")
    qtbot.wait(60)
    dialog = _named(page, "mapLessonDialog")
    scroll = _named(page, "mapLessonDialogScroll")
    assert dialog.property("visible")
    dialog.setProperty("height", 400)
    qtbot.wait(30)
    assert scroll.property("contentHeight") > scroll.height()
    texts = [obj.property("text") for obj in _visual_items(scroll)]
    assert "Foundation 2" in texts, str(texts)
    assert "Related case 29" in texts
    assert "Repetitions: 7" in texts
    assert "Next review in 2 days" in texts
    page.setProperty("searchText", "absent skill")
    qtbot.wait(30)
    assert _value(page, "selected")["id"] == "skill_3"
    assert dialog.property("visible")
    assert viewport.width() == expected_width
    assert messages == []


def test_skill_map_renders_authored_code_lesson_read_only(ui, qtbot):
    win, backend, messages = ui
    code = "value = input('Value:')\nprint(value)"
    backend.tutor.graph.skills["sample.root"].lesson = [{
        "type": "code", "language": "python", "code": code,
    }]
    win.setProperty("page", 3)
    page = _find(win, "KnowledgeMapPage")
    node = next(
        node for node in backend.knowledgeMap()["nodes"] if node["id"] == "sample.root"
    )
    page.setProperty("selected", node)
    _invoke(_named(page, "mapOpenLesson"), "click")
    qtbot.wait(60)

    blocks = _named(page, "mapLessonContentBlocks")
    code_block = _evaluate(blocks, "itemAt(0).children[1]")
    assert _evaluate(code_block, "isDisplayOnly")
    assert _evaluate(code_block, "displayedCode") == code
    assert _named(code_block, "codeLineNumbers").property("text") == "1\n2"
    assert messages == []


def test_lesson_scroll_uses_smooth_keyboard_movement(ui, qtbot):
    win, _, messages = ui
    win.setProperty("page", 1)
    practice = _find(win, "PracticePage")
    paragraphs = [
        f"Lesson paragraph {index}. " + "Read this explanation carefully. " * 12
        for index in range(24)
    ]
    practice.setProperty("task", {
        "kind": "lesson",
        "title": "Keyboard scrolling",
        "guide": {"definition": "A test lesson."},
        "lesson": paragraphs,
    })
    practice.setProperty("phase", "intro")
    qtbot.wait(60)

    assert _evaluate(practice, "contentItem.contentHeight > contentItem.height")
    assert _evaluate(practice, "keyboardScrollEnabled")
    win.requestActivate()
    qtbot.wait(30)
    QTest.keyClick(win, Qt.Key_PageDown)
    qtbot.wait(50)
    intermediate = _evaluate(practice, "contentItem.contentY")
    assert 0 < intermediate < practice.height() * 0.82
    qtbot.wait(250)
    assert _evaluate(practice, "contentItem.contentY") > intermediate

    QTest.keyClick(win, Qt.Key_End)
    qtbot.wait(260)
    assert _evaluate(practice, "contentItem.contentY") == pytest.approx(
        _evaluate(practice, "contentItem.contentHeight - contentItem.height"), abs=1
    )
    assert messages == []


def test_skill_map_renders_long_native_list_lessons(ui, qtbot):
    win, backend, messages = ui
    ordered_items = [f"Step {index}: perform the verified action." for index in range(1, 31)]
    backend.tutor.graph.skills["sample.root"].lesson = [
        {"type": "ordered_list", "items": ordered_items},
        {"type": "bullet_list", "items": ["Check the result.", "Record the evidence."]},
    ]
    win.setProperty("page", 3)
    page = _find(win, "KnowledgeMapPage")
    node = next(
        node for node in backend.knowledgeMap()["nodes"] if node["id"] == "sample.root"
    )
    page.setProperty("selected", node)
    _invoke(_named(page, "mapOpenLesson"), "click")
    qtbot.wait(60)

    dialog = _named(page, "mapLessonDialog")
    scroll = _named(page, "mapLessonDialogScroll")
    blocks = _named(page, "mapLessonContentBlocks")
    assert dialog.property("visible")
    assert _evaluate(blocks, "count") == 2
    assert _evaluate(blocks, "itemAt(0).children[2].objectName") == "contentListBlock"
    assert _evaluate(blocks, "itemAt(0).children[2].items.length") == len(ordered_items)
    assert _evaluate(blocks, "itemAt(0).children[2].children[29].children[0].text") == "30."
    assert _evaluate(blocks, "itemAt(0).children[2].children[29].children[1].text") == ordered_items[-1]
    assert _evaluate(blocks, "itemAt(1).children[2].objectName") == "contentListBlock"
    assert scroll.property("contentHeight") > scroll.height()
    assert messages == []


def test_map_context_from_prerequisite_payload_without_edges(knowledge_map, qtbot):
    page, nodes, messages = knowledge_map
    nodes[0]["prerequisites"] = ["skill_2"]
    page.setProperty("graph", {"nodes": nodes, "edges": []})
    page.setProperty("searchText", "target")
    assert page.property("matchCount") == 1
    assert page.property("contextCount") == 0
    assert len(_value(page, "visibleNodes")) == len(nodes)
    visible_edges = _value(page, "visibleEdges")
    assert {"from": "skill_2", "to": "skill_0", "kind": "prerequisite"} in visible_edges
    assert all(edge["kind"] == "prerequisite" for edge in visible_edges)
    qtbot.wait(30)
    assert messages == []




























@pytest.mark.parametrize("width", [980, 1440])
def test_sample_lesson_guides_render_at_supported_widths(ui, qtbot, width):
    win, backend, messages = ui
    win.setProperty("width", width)
    win.setProperty("page", 1)
    practice = _find(win, "PracticePage")
    assert QMetaObject.invokeMethod(practice, "begin", Qt.DirectConnection, Q_ARG("QVariant", "next"))
    qtbot.wait(60)
    task = _value(practice, "task")
    assert task["guide"]["definition"]
    guide = _named(practice, "practiceLessonGuide")
    texts = [obj.property("text") for obj in _visual_items(guide)]
    assert task["guide"]["definition"] in texts
    for decision in task["guide"]["decision_tree"]:
        assert decision["question"] in texts
        assert decision["yes"] in texts
        assert decision["no"] in texts
    assert guide.width() > 300

    win.setProperty("page", 3)
    page = _find(win, "KnowledgeMapPage")
    nodes = backend.knowledgeMap()["nodes"]
    assert all("guide" not in node and "lesson" not in node for node in nodes)
    for node in nodes:
        page.setProperty("selected", node)
        _invoke(_named(page, "mapOpenLesson"), "click")
        qtbot.wait(2)
        blocks = _named(page, "mapLessonContentBlocks")
        assert blocks is not None, node["id"]
        skill_details = backend.knowledgeMapSkillDetails(node["id"])
        lesson = _value(page, "selectedDetails")["lesson"]
        assert lesson == skill_details["lesson"]
        assert _evaluate(blocks, "count") == len(lesson)
        if lesson:
            assert _evaluate(blocks, "itemAt(0).block") == lesson[0]
    assert any(node["cases"] for node in nodes)
    dialog = _named(page, "mapLessonDialog")
    assert dialog.property("visible")
    dialog_scroll = _named(page, "mapLessonDialogScroll")
    visible_texts = [obj.property("text") for obj in _visual_items(dialog_scroll) if obj.isVisible()]
    assert not any("undefined" in str(text) for text in visible_texts)
    assert "When this comes in handy" not in visible_texts
    assert "How to work through it" not in visible_texts
    assert "Let's make it concrete" not in visible_texts
    assert messages == []


@pytest.mark.parametrize("theme", ["sea-glass", "aurora"])
def test_decision_flow_balanced_branches_in_practice_guide(ui, qtbot, theme):
    win, backend, messages = ui
    win.setProperty("theme", theme)
    win.setProperty("width", 1440)
    win.setProperty("page", 1)
    practice = _find(win, "PracticePage")
    assert QMetaObject.invokeMethod(practice, "begin", Qt.DirectConnection, Q_ARG("QVariant", "next"))
    guide = _named(practice, "practiceLessonGuide")
    flow = _find(guide, "DecisionFlow")
    decisions = [{"question": "Are annual net benefits constant and positive?",
                  "yes": "Use the simple ratio as a timing approximation, then validate the operating "
                         "assumptions and compare discounted value before choosing an investment.",
                  "no": "Accumulate actual dated cash flows."}]
    flow.setProperty("decisions", decisions)
    qtbot.wait(60)
    flow_side_by_side = flow.width() >= 560
    assert flow.property("sideBySide") is flow_side_by_side
    outcomes = [item for item in _visual_items(flow) if item.objectName() == "decisionOutcome"]
    assert len(outcomes) == 2
    assert abs(outcomes[0].width() - outcomes[1].width()) <= 1
    positions = [item.mapToItem(flow, QPointF(0, 0)) for item in outcomes]
    if flow_side_by_side:
        assert abs(outcomes[0].height() - outcomes[1].height()) < 1
        assert abs(positions[0].y() - positions[1].y()) < 1
        assert positions[0].x() + outcomes[0].width() < positions[1].x()
    else:
        assert abs(positions[0].x() - positions[1].x()) < 1
        assert positions[0].y() + outcomes[0].height() < positions[1].y()
    assert messages == []
