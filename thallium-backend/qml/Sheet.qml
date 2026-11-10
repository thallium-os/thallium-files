import QtQuick
import QtQuick.Controls

// The Thallium 81 dialog: a chamfered panel with corner brackets, a header
// with a mono kicker over the title beside a framed glyph, the content,
// and a darker footer with the Escape hint and the buttons. `danger`
// lights the accents in the danger colour, for dialogs that destroy.
Popup {
  id: sheet

  property string title: ""
  property string icon: "folder"
  // A short line in spaced capitals over the title: what the dialog is.
  property string kicker: ""
  property bool danger: false
  default property alias content: body.data
  property alias buttons: footRow.data
  property bool showFooter: true
  readonly property color tone: sheet.danger ? Theme.cRed : Theme.cGreen
  // The height the window leaves the dialog; past it the content scrolls.
  readonly property real room: (Overlay.overlay ? Overlay.overlay.height : 720) - 48

  anchors.centerIn: Overlay.overlay
  width: 460
  height: Math.min(implicitHeight, sheet.room)
  margins: 24
  modal: true
  focus: true
  padding: 0

  // A danger dialog tints the dimmed window red, as an alert.
  Overlay.modal: Rectangle { color: sheet.danger ? Qt.rgba(0.16, 0, 0, 0.72) : "#B0000000" }

  enter: Transition {
    NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Theme.tFast; easing.type: Easing.OutCubic }
  }
  exit: Transition {
    NumberAnimation { property: "opacity"; from: 1; to: 0; duration: Theme.tFast }
  }

  background: Item {
    ChamferPanel {
      id: frame
      anchors.fill: parent
      fill: Theme.cBase
      stroke: sheet.danger ? Qt.rgba(Theme.cRed.r, Theme.cRed.g, Theme.cRed.b, 0.55) : Theme.cLine
      cut: 18
      accent: sheet.tone
    }
    CornerBrackets {
      anchors.fill: parent
      anchors.margins: 7
      size: 9
      weight: 1
      color: sheet.tone
    }
  }

  contentItem: Column {
    width: sheet.width

    Item {
      width: parent.width
      height: 76

      // The glyph in a framed square, lit in the accent.
      Rectangle {
        id: headIcon
        x: 26
        anchors.verticalCenter: parent.verticalCenter
        width: 38
        height: 38
        color: Qt.rgba(sheet.tone.r, sheet.tone.g, sheet.tone.b, 0.08)
        border.width: 1
        border.color: Qt.rgba(sheet.tone.r, sheet.tone.g, sheet.tone.b, 0.45)
        Icon {
          anchors.centerIn: parent
          name: sheet.icon
          size: 17
          tint: sheet.tone
        }
      }
      Column {
        anchors.left: headIcon.right
        anchors.leftMargin: 14
        anchors.right: close.left
        anchors.rightMargin: 12
        anchors.verticalCenter: parent.verticalCenter
        spacing: 5
        Text {
          visible: sheet.kicker.length > 0
          text: sheet.kicker.toUpperCase()
          color: sheet.tone
          font.family: Theme.fontMono
          font.pixelSize: 9
          font.bold: true
          font.letterSpacing: 3
        }
        Text {
          width: parent.width
          text: sheet.title
          elide: Text.ElideMiddle
          color: Theme.cFg
          font.family: Theme.fontHuman
          font.pixelSize: 17
          font.weight: Font.DemiBold
        }
      }
      IconButton {
        id: close
        anchors.right: parent.right
        anchors.rightMargin: 26
        anchors.verticalCenter: parent.verticalCenter
        implicitWidth: 30
        implicitHeight: 30
        icon: "x"
        iconSize: 14
        hint: "Close (Escape)"
        onClicked: sheet.close()
      }
    }

    Rectangle {
      x: 1
      width: parent.width - 2
      height: 1
      color: Theme.cDead
    }

    // The content scrolls when the window is too short to show it all.
    Flickable {
      id: bodyView
      x: 28
      width: parent.width - 56
      height: Math.min(body.implicitHeight, Math.max(120, sheet.room - 77 - (sheet.showFooter ? 66 : 0)))
      contentHeight: body.implicitHeight
      clip: true
      interactive: contentHeight > height
      boundsBehavior: Flickable.StopAtBounds
      ScrollBar.vertical: ScrollBar { policy: bodyView.interactive ? ScrollBar.AsNeeded : ScrollBar.AlwaysOff }
      Column {
        id: body
        width: bodyView.width
        topPadding: 20
        bottomPadding: 24
        spacing: 12
      }
    }

    Item {
      visible: sheet.showFooter
      width: parent.width
      height: sheet.showFooter ? 66 : 0
      Rectangle {
        anchors.fill: parent
        anchors.margins: 1
        color: Theme.cBar
        Rectangle { width: parent.width; height: 1; color: Theme.cDead }
      }
      Row {
        x: 28
        anchors.verticalCenter: parent.verticalCenter
        spacing: 8
        Rectangle {
          anchors.verticalCenter: parent.verticalCenter
          width: escKey.implicitWidth + 12
          height: 20
          color: "transparent"
          border.width: 1
          border.color: Theme.cLine
          Kbd { id: escKey; anchors.centerIn: parent; text: "ESC"; font.pixelSize: 8 }
        }
        Kbd { anchors.verticalCenter: parent.verticalCenter; text: "CLOSE"; font.pixelSize: 8 }
      }
      Row {
        id: footRow
        anchors.right: parent.right
        anchors.rightMargin: 26
        anchors.verticalCenter: parent.verticalCenter
        spacing: 8
      }
    }
  }
}
