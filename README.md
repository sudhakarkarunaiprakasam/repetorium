<p align="center">
  <img src="src/repetorium/qml/icons/repetorium.svg" alt="Repetorium logo: layered cards with a repeat arrow" width="112" height="112">
</p>

# Repetorium

**Practice, Review, Apply**

Repetorium is an offline-first desktop app for practicing knowledge, building
durable recall, and applying ideas. The app ships without learning content.
Create a content pack in the supported format or use the downloadable
`RepetoriumSkills.MD` instructions to map material you already have.

## Developer Setup

Requires Python 3.12 or newer and `uv`.

```powershell
uv sync
uv run repetorium
uv run pytest
uv run ruff check src tests scripts/build.py
```

## Future Content Visuals

The current content format does not yet support images in lessons or question
exhibits. A future enhancement is planned for pack-contained images, with
accessible descriptions, optional captions, and support across pack import,
export, and mixed libraries. Initial support is expected to focus on common
static image formats; arbitrary SVG and a general-purpose diagram system are
not currently planned.

The development checkout intentionally has no default learning library. Import
a content-pack ZIP through **Library**, then set its lesson goal and practice
days in **Settings** to begin, or set
`REPETORIUM_CONTENT_DIR` to an existing content directory before launch. See
[Content Pack Format](KNOWLEDGE_LIBRARY.md) for the workflow and
[RepetoriumSkills.MD](src/repetorium/resources/RepetoriumSkills.MD) for the
supported file format.

## Content Packs and Progress

Library can import, export, rename, and delete content packs. Renaming changes
the title shown in Repetorium without changing the pack's contents. Settings
lets you choose any installed packs to practice, from one pack to all packs.
Importing a pack adds it to the lesson selection with a goal of 0 and no
practice days. Existing pack goals and practice days remain unchanged. Goals
and practice days must be set explicitly in Settings.
Selecting or importing packs does not redistribute existing goals. Changing a
goal never changes selected practice days; update those explicitly in Settings.
Use each pack's **Info** button to
review its purpose, contents, authoring intent, quiz inventory, and work-in-
progress notes. Combined practice namespaces colliding skill IDs so both
versions remain usable.

Exports contain the selected library and a point-in-time snapshot of mastery,
review scheduling, streak, daily XP/study totals, and lifetime totals. After
importing an exported ZIP, you can choose to restore its snapshot. Restoring
replaces saved state for matching skill IDs, preserves unrelated skills, and
never reduces existing XP or lifetime study-time totals. Question-level attempt
history, raw answers, and personal notes are not included.

Progress is stored locally in `knowledge.sqlite3` under the platform's
user-data directory (`%LOCALAPPDATA%\repetorium` on Windows). Set
`REPETORIUM_DATA_DIR` to use a separate profile. Progress follows stable skill
IDs across pack changes; changing a pack ends active study sessions but retains
saved progress. On POSIX systems the profile directory must be owned by the
current user and is restricted to that user.

## Learning Model

The tutor supports prerequisite-aware lessons, practice, spaced review,
diagnostics, mock assessments, and concept reflections. Mastery status and XP
are practice signals, not claims about intelligence or guaranteed long-term
retention. The app works offline and does not call an AI service.

The Skill Map shows skills in a compact prerequisite network, with a mastery
summary, status legend, and suggested next skill. Zoom in to reveal prerequisite
arrows; searching highlights matching skills while keeping the full map visible.
Category and domain filters retain prerequisite context. Selecting a skill gives
it a primary treatment, highlights only its directly connected skills, and
fades the rest. The map shows only arrows attached to the selected skill, using
lightweight curved connectors with arrowheads aligned to their direction.
Activate the selection again or press Escape to clear it. Mastery status remains
available in the theme-aware status legend without hover tooltips. Shift-drag a
rectangle over the map to zoom into that region. Large maps cluster skills by
strand and gently pull prerequisite-linked skills closer together; smaller maps
retain their compact layout. The selected skill's lesson and reflection remain
available through **Open Lesson**. Choose from SeaGlass, Ivory, Terminal,
Aurora, and Paper in **Settings**. Paper and Ivory include a very subtle
texture.

Skill Map state colors are drawn from the active theme's own palette and vary
by theme. They remain subdued while keeping each state readable and distinct.

## Build

Builds are host-native: build the Windows executable on Windows and the Linux
AppImage on Linux. See [Building](docs/BUILDING.md).

```bash
uv run python scripts/build.py --target linux
```

End-user releases are native application binaries. The source code and
application are available under the MIT License. The application binary
contains the app and content-format instructions, but no learning pack. Users
import content packs themselves. Third-party components and bundled assets may
have separate license terms; see their notices, including
[the icon license](src/repetorium/qml/icons/LICENSE).
To add the Linux build to your desktop menu after building, run:

```bash
uv run python scripts/build.py --target linux --install-desktop-entry
```

On Windows, build the executable and Microsoft Store MSIX package on a Windows
host. See [Windows MSIX packaging](docs/BUILDING.md#windows-msix-for-microsoft-store)
for the Partner Center identity values and Windows SDK prerequisites:

```powershell
uv run --group build python scripts/build.py --target windows
```

Set the Store identity values in a local `.env` file (start from
[`.env.example`](.env.example)). `.env` is ignored by Git. These values are
public package metadata, not credentials.

## Project References

See [Learning Software](docs/LEARNING_SOFTWARE.md) for how the tutor works and
[Learning Software Design and Evidence](docs/LEARNING_DESIGN.md) for its
learning mechanisms and supporting research. The shared cross-platform UI
language is described in [Design Language](docs/DESIGN_LANGUAGE.md).

Repetorium uses Python, Qt/PySide6, SQLite, PyYAML, platformdirs, and Lucide.
Third-party notices for the bundled icons are in
[the icon license](src/repetorium/qml/icons/LICENSE).

## License

Repetorium is licensed under the [MIT License](LICENSE). This license applies
to the Repetorium source code and application. Third-party components and
bundled assets remain subject to their own licenses, identified with those
components.

## Issues and Support

Repetorium is provided as is, without user support. Issues are for
reproducible bug reports only; they are read periodically, but responses and
fixes are not guaranteed. Questions, help requests, and feature requests may
be closed without reply.

## Contributing

Repetorium is open source under the MIT License, but I maintain this repository
for my own use and will not be accepting pull requests. You are welcome to fork
the repository and build or adapt it as you like under the terms of the
license.

For the maintainer's local development setup, use:

```bash
uv run pytest
uv run ruff check src tests scripts/build.py
```
