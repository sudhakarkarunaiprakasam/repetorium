import QtQuick
import QtQuick.Controls

ScrollView {
    id: root

    property bool keyboardScrollEnabled: true

    contentWidth: availableWidth
    focus: keyboardScrollEnabled

    Keys.onPressed: event => {
        if (!keyboardScrollEnabled) return
        switch (event.key) {
        case Qt.Key_Up:
            scrollBy(-72)
            break
        case Qt.Key_Down:
            scrollBy(72)
            break
        case Qt.Key_PageUp:
            scrollBy(-height * 0.82)
            break
        case Qt.Key_PageDown:
            scrollBy(height * 0.82)
            break
        case Qt.Key_Home:
            scrollTo("start")
            break
        case Qt.Key_End:
            scrollTo("end")
            break
        default:
            return
        }
        event.accepted = true
    }

    function scrollBy(delta) {
        const flickable = contentItem
        if (!flickable || flickable.contentHeight <= flickable.height) return
        scrollAnimation.stop()
        scrollAnimation.target = flickable
        scrollAnimation.property = "contentY"
        scrollAnimation.from = flickable.contentY
        scrollAnimation.to = Math.max(
            0, Math.min(flickable.contentHeight - flickable.height, flickable.contentY + delta))
        scrollAnimation.start()
    }

    function scrollTo(position) {
        const flickable = contentItem
        if (!flickable || flickable.contentHeight <= flickable.height) return
        scrollBy(position === "start" ? -flickable.contentY
                                      : flickable.contentHeight - flickable.height - flickable.contentY)
    }

    NumberAnimation {
        id: scrollAnimation
        duration: 220
        easing.type: Easing.OutCubic
    }

}
