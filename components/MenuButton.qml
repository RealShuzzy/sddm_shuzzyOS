import QtQuick 2.15

Rectangle {
  property int size: 0
  property string lable: ""

  id: root
  width: size
  height: size
  radius: rounding
  color: (root_ma.containsMouse || root.focus) ? "#55000000" : "transparent"
  Keys.enabled: true

  Image {
    source: "../icons/" + lable + ".svg"
    width: root.size / 1.5
    height: root.size / 1.5
    smooth: true
    anchors.centerIn: parent
  }

  MouseArea {
    id: root_ma
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
  }

  Keys.onPressed: function (event) {
    if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
      switch (lable) {
        case "poweroff": 
          sddm.poweroff() 
          break
        case "reboot": 
          sddm.reboot() 
          break
        case "suspend": 
          sddm.suspend() 
          break
        case "session": 
          break
      }
    }
  }
}