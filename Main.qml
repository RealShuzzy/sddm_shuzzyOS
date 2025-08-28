import QtQuick 2.15
import QtQuick.Layouts 1.15
import "components"

Rectangle {
  id: screen
  width: Screen.width
  height: Screen.height

  property int rounding: 20
  property int currentSession: sessionModel.lastIndex

  function closeSessionMenu() {
    console.log("closing sessionMenu Function")

    if (username.text === "") {
      username.forceActiveFocus()
    } else {
      password.forceActiveFocus()
    }

    sessionMenu.visible = false

    if (menu.visible) {
      menu.visible = false
    }
  }
  
  Background {
    source: Qt.resolvedUrl(config.background)
  }

  ColumnLayout {
    anchors.centerIn: parent
    width: parent.width / 3
    height: parent.height

    Clock {id: clock}

    Item {
      id: loginForm
      Layout.preferredWidth: parent.width
      Layout.preferredHeight: parent.height / 5
      anchors.top: clock.bottom

      Column {
        anchors.centerIn: parent
        width: parent.width / 1.75
        height: parent.height / 1.75
        spacing: parent.height / 12

        Item {
          width: parent.width
          height: parent.height / 3.5

          Username {id: username}
        }

        Item {
          width: parent.width
          height: parent.height / 3.5

          Password {id: password}
        }

        Item {
          width: parent.width
          height: parent.height / 3.5

          Login {id: login}
        }
      }
    }

    Rectangle {
      id: spacer
      color:"transparent"
      width: parent.width
      height: parent.height / 3.5
      anchors.top: loginForm.bottom

      SessionMenu {
        id: sessionMenu
        width: menu_bg.width
      }
    }

    Item {
      id: menu
      width: parent.width
      height: parent.height / 14
      anchors.top: spacer.bottom
      visible: false

      Rectangle {
        id: menu_bg
        color:"#55000000"
        radius: rounding
        width: childrenRect.width + menu_bg.height / 1.5
        height: parent.height / 1.5
        anchors.centerIn: parent

        Row {
          anchors.centerIn: parent
          spacing: menu_bg.height / 6
          MenuButton {
            id: poweroff
            lable: "poweroff"
            size: menu_bg.height
          }

          MenuButton {
            id: reboot
            lable: "reboot"
            size: menu_bg.height
          }

          MenuButton {
            id: suspend
            lable: "suspend"
            size: menu_bg.height
          }

          MenuButton {
            id: session
            lable: "session"
            size: menu_bg.height
          }
        }
      }
    }
  }

  // Menu controls
  Keys.onPressed: function (event) {
    // ESC
    if (event.key === Qt.Key_Escape) {

      if (sessionMenu.visible) {
        if (menu.visible) {
          sessionMenu.visible = false
          poweroff.forceActiveFocus()
          return
        } else {
            closeSessionMenu()
        }
      }

      if (!menu.visible) {
        menu.visible = true
        poweroff.forceActiveFocus()
        return
      }

      // Cycle through menu
      poweroff.focus ? reboot.forceActiveFocus()
      : reboot.focus ? suspend.forceActiveFocus()
      : suspend.focus ? (session.forceActiveFocus(), sessionMenu.visible = true)
      : poweroff.forceActiveFocus()

    // Enter
    } else if (event.key === Qt.Key_Enter || event.key === Qt.Key_Return) {

      // session focus
      if (sessionFocusCatcher.focus || session.focus) {
        closeSessionMenu()
        return

      // username focus
      } else if (username.focus) {
        password.forceActiveFocus()

      // password or login focus
      } else if (password.focus || login.focus) {
        sddm.login(username.text, password.text, currentSession)
      }

    // F1
    }else if (event.key === Qt.Key_F1) {
      sddm.poweroff()

    // F2
    } else if (event.key === Qt.Key_F2) {
      sddm.reboot()
      
    // F3
    } else if (event.key === Qt.Key_F3) {
      sddm.suspend()
      
    // F4
    } else if (event.key === Qt.Key_F4) {

      if (menu.visible) {
        menu.visible = false
      }
      
      if (!sessionMenu.visible) {
        sessionMenu.visible = true
        sessionFocusCatcher.forceActiveFocus()
        return
      } else {
        closeSessionMenu()
        return
      }

    // Up
    } else if (event.key === Qt.Key_Up) {
        if (sessionMenu.visible) {
          (currentSession > 0) && (currentSession -= 1)
        return
        }
    // Down
    } else if (event.key === Qt.Key_Down) {
        if (sessionMenu.visible) {
          (currentSession < sessionModel.count -1) && (currentSession += 1)
        return
        }
    }
  }

  Item {
    id: sessionFocusCatcher
    focus: true
    visible: false
  }

  // Focus at start
  Component.onCompleted: {
    if (username.text === "") {
      username.forceActiveFocus()
    } else {
      password.forceActiveFocus()
    }
  }
}