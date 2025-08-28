import QtQuick 2.15
import QtQuick.Controls 2.15 as QQC

QQC.Button {
  id: login
  anchors.centerIn: parent
  width: parent.width / 2.5
  height: parent.height
  background: Rectangle {
    color: login.pressed ? "#88000000" : login.focus ? "#88000000" : login.hovered? "#88000000" : "#55000000"
    radius: rounding
  }
  text: "Login"
  font.family: "FiraCode Nerd Font"
  contentItem: Text {
    text: login.text
    color: "white"
    font.pixelSize: 15
    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter
  }
  onClicked: { sddm.login(username.text, password.text, currentSession) }
  
  KeyNavigation.tab: username; KeyNavigation.backtab: password
}