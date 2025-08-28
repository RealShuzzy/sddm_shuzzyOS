import QtQuick 2.15

Rectangle {
  id: root
  width: parent.width / 2
  height: sessionModel.count * spacer.height / 9
  radius: rounding
  color: "#55000000"
  anchors.centerIn: parent

  visible: false

  Column {
    anchors.fill: parent
    Repeater {
      id: root_rep
      model: sessionModel
      delegate: Rectangle {
        id: root_item
        width: parent.width
        height: spacer.height / 9
        color: sessionList_ma.containsMouse || index === currentSession ? "#55000000" : "#00000000"
        radius: rounding

        Text {
            id: sessionList_text
            text: model.name
            color: index === currentSession ? "white" : "#cccccc"
            font.pixelSize: spacer.height / 20
            anchors.centerIn: parent
            font.family: "FiraCode Nerd Font"
        }

        MouseArea {
            id: sessionList_ma
            anchors.fill: parent
            onClicked: {
                currentSession = index
                root.visible = false
            }
        }
      }
    }
  }
}