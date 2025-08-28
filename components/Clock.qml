import QtQuick 2.15

Item {
  height: parent.height / 2.25
  width: parent.width

  Item {
    width: parent.width / 1.5
    height: parent.height / 3.5
    anchors.bottom: clock.bottom
    anchors.bottomMargin: parent.height / 5
    anchors.horizontalCenter: clock.horizontalCenter

    Column {
      width: parent.width
      height: parent.height

      Item {
        width: parent.width
        height: parent.height / 1.5

        Text {
          id: clock_time
          anchors.centerIn: parent
          color: "white"
          text: Qt.formatTime(new Date(), "HH:mm")
          font.family: "FiraCode Nerd Font"
          font.pixelSize: parent.height
          
          Timer {
            id: clock_timer
            interval: 60000
            running: true
            repeat: true
            triggeredOnStart: true
            onTriggered: {
              clock_time.text = Qt.formatTime(new Date(), "HH:mm")
              var now = new Date()
              var msUnitlNextMinute = (60 - now.getSeconds()) * 1000
              clock_time.Timer.interval = msUnitlNextMinute
            }
          }
        }
      }

      Item {
        width: parent.width
        height: parent.height / 3

        Text {
          id: date
          anchors.centerIn: parent
          color: "white"
          text: Qt.formatDate(new Date(), "dddd d")
          font.family: "FiraCode Nerd Font"
          font.pixelSize: parent.height

          Timer {
            interval: 6000
            running: true
            repeat: true
            onTriggered: date.text = Qt.formatDate(new Date(), "dddd d")
          }
        }
      }
      
    }
  }
}