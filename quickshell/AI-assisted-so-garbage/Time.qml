import QtQuick
import Quickshell

Item {
  id: rootTime

  property string fontx: "CaskaydiaMono Nerd Font"

  implicitWidth: timeText.implicitWidth
  implicitHeight: timeText.implicitHeight

  Row {
    id: timeText
    spacing: 10
    anchors.centerIn: parent

    Text { // Date
      text: Proc.date
      font.family: fontx 
    }
    Text { // Time
      text: Proc.time
      font.family: fontx
    }
  }
}
