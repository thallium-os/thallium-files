import QtQuick

// One word of a choice set in a HUD heading: spaced mono capitals, lit in
// the accent when chosen and brightened under the pointer.
Text {
  id: choice
  property bool active: false
  signal picked

  anchors.verticalCenter: parent ? parent.verticalCenter : undefined
  text: ""
  color: choice.active ? Theme.cGreen : choiceMouse.containsMouse ? Theme.cFg : Theme.cMuted
  font.family: Theme.fontMono
  font.pixelSize: 11
  font.letterSpacing: 2
  font.capitalization: Font.AllUppercase

  MouseArea {
    id: choiceMouse
    anchors.fill: parent
    anchors.margins: -4
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: choice.picked()
  }
}
