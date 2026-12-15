import QtQuick
import Quickshell

Item {
  id: rootMenu
  width: buttonMenu.width; height: buttonMenu.height

  Rectangle {
    id: buttonMenu
    width: 20; height: 20
    radius: 6
    color: "#3b4261"

    Text {
      text: "󰁈 "
      anchors.centerIn: parent
      color: "#c0caf5"
      font.pixelSize: 13
    }
  }
}
