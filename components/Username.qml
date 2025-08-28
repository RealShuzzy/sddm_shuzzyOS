import QtQuick 2.15
import QtQuick.Controls 2.15 as QQC

QQC.TextField {
  id: username
  anchors.centerIn: parent
  horizontalAlignment: Text.AlignHCenter
  width: parent.width
  height: parent.height
  color: "white"
  background : Rectangle {
    color: "#55000000"
    radius: rounding
  }
  text: userModel.lastUser
  placeholderText: "Username"
  placeholderTextColor: "#cccccc"
  font.family: "FiraCode Nerd Font"
  font.pixelSize: 15

  KeyNavigation.tab: password; KeyNavigation.backtab: login
}