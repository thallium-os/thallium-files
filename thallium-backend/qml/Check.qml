import QtQuick

// A square check: filled with the accent and ticked in the void colour
// when on, a dark well with a hairline edge when off, and the edge lit
// under the pointer. An optional label sits beside it.
Item {
  id: check
  property bool checked: false
  property string text: ""
  signal toggled(bool checked)

  implicitWidth: row.implicitWidth
  implicitHeight: 22
  opacity: check.enabled ? 1 : 0.4

  Row {
    id: row
    anchors.verticalCenter: parent.verticalCenter
    spacing: 9
    Rectangle {
      width: 18
      height: 18
      radius: 0
      color: check.checked ? Theme.cGreen : (mouse.containsMouse ? Theme.cDim : Theme.cBase)
      border.width: 1
      border.color: check.checked || mouse.containsMouse ? Theme.cGreen : Theme.cLine
      Behavior on color { ColorAnimation { duration: Theme.tFast } }
      Icon {
        anchors.centerIn: parent
        visible: check.checked
        name: "check"
        size: 13
        tint: Theme.cBase
      }
    }
    Text {
      visible: check.text.length > 0
      anchors.verticalCenter: parent.verticalCenter
      text: check.text
      color: Theme.cFg
      font.family: Theme.fontHuman
      font.pixelSize: 13
    }
  }

  MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: {
      check.checked = !check.checked
      check.toggled(check.checked)
    }
  }
}
