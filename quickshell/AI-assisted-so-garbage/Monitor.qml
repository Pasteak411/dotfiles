import QtQuick
import Quickshell

Item {
  id: rootMonitor

  property string fontx: "CaskaydiaMono Nerd Font"
  // property alias infosRow: infosText

  anchors.fill: parent
  implicitWidth: infosText.implicitWidth
  implicitHeight: infosText.implicitHeight

  Row {
    id: infosText
    spacing: 10
    anchors {
      right: parent.right
      verticalCenter: parent.verticalCenter
      rightMargin: 10
    }

    Text { // CPU Infos
      text: " " + Proc.cpuUsage + "%"
      font.family: fontx
    }
    Text { // CPU Infos
      text: " " + Proc.memUsage + "%"
      font.family: fontx
    }
    Text {
      // text: "󰉉 " + Proc.diskUsage + "%"
      text: " " + Proc.diskUsage + "%"
      font.family: fontx
    }
  }
}
