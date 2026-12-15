import Quickshell
import QtQuick

Item {

  implicitWidth: deco.implicitWidth
  implicitHeight: deco.implicitHeight
  anchors {}

  Text {
    id: deco
    // text: " "
    // text: " "
    text: "󱄅  "
    font.pixelSize: 28
    anchors {
      left: parent.left
      verticalCenter: parent.verticalCenter
      leftMargin: 5
    }
  }
}
