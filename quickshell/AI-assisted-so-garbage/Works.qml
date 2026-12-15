import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

RowLayout {

  spacing: 8
  anchors {
    margins: 10
    verticalCenter: parent.verticalCenter
    left: parent.right
  }

  Repeater {
    model: 9

    Text {
      property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
      property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)
      text: index + 1
      color: isActive ? "#000000" : (ws ? "#9C9C9C" : "#CCCCCC")
      font { pixelSize: 18; bold: true; family: "CaskaydiaMono Nerd Font" }

      MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: Hyprland.dispatch("hl.dsp.focus({workspace = " + (index + 1) + "})")
      }
    }
  }
}
