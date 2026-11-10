import QtQuick
import QtQuick.Controls

// One action on the held bar: its glyph over a spaced mono label, lit in
// the accent on hover with a bar at its foot. `danger` lights it in the
// danger colour instead; `compact` drops the label for a narrow pane.
Item {
  id: action
  property string icon: "file"
  property string label: ""
  property string hint: ""
  property bool danger: false
  property bool compact: false
  readonly property bool lit: mouse.containsMouse && action.enabled
  readonly property color tone: action.danger ? Theme.cRed : Theme.cGreen
  signal clicked

  implicitWidth: action.compact ? 36 : Math.max(52, caption.implicitWidth + 18)
  implicitHeight: 42
  opacity: action.enabled ? 1 : 0.38

  Rectangle {
    anchors.fill: parent
    color: action.lit ? Qt.rgba(action.tone.r, action.tone.g, action.tone.b, 0.1) : "transparent"
    Behavior on color { ColorAnimation { duration: Theme.tFast } }
  }
  Rectangle {
    anchors.bottom: parent.bottom
    anchors.horizontalCenter: parent.horizontalCenter
    width: action.lit ? parent.width - 8 : 0
    height: 2
    color: action.tone
    Behavior on width { NumberAnimation { duration: Theme.tFast; easing.type: Easing.OutCubic } }
  }

  Column {
    anchors.centerIn: parent
    spacing: 5
    Icon {
      anchors.horizontalCenter: parent.horizontalCenter
      name: action.icon
      size: 15
      shade: 0.85
      tint: action.lit ? action.tone : "transparent"
    }
    Text {
      id: caption
      visible: !action.compact
      anchors.horizontalCenter: parent.horizontalCenter
      text: action.label.toUpperCase()
      color: action.lit ? action.tone : Theme.cMuted
      font.family: Theme.fontMono
      font.pixelSize: 8
      font.bold: true
      font.letterSpacing: 2
    }
  }

  MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onClicked: action.clicked()
  }

  ToolTip.visible: action.hint.length > 0 && mouse.containsMouse
  ToolTip.delay: 600
  ToolTip.text: action.hint
}
