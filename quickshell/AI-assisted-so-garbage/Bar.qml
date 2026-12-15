import QtQuick
import Quickshell

PanelWindow {
  id: rootBar

  color: "transparent"
  implicitHeight: 38;

  anchors {
    top: true
    left: true
    right: true
  }

  Rectangle {
    id: mainBar
    color: "white"
    radius: 8
    height: rootBar.height - 8; width: infos.implicitWidth + 24
    anchors {
      horizontalCenter: parent.horizontalCenter
      top: parent.top
      topMargin: 8
    }
    Time { id: infos; anchors.centerIn: parent }
  }

  Rectangle {
    id: rightBar
    color: "white"
    radius: 8
    height: rootBar.height - 8; width: monitor.implicitWidth + 24
    anchors {
      top: parent.top
      right: parent.right
      topMargin: 8
      rightMargin: 8
    }
    Monitor { id: monitor; anchors.centerIn: parent }
  }
  
  Rectangle {
    id: notRightBar
    color: "white"
    radius: 8
    width: 30
    anchors {
      top: rightBar.top;
      right: rightBar.left;
      verticalCenter: rightBar.verticalCenter
      rightMargin: 8
    }
    Menu { anchors { centerIn: parent } }
  }

  Rectangle {
    id: leftBar
    color: "white"
    radius: 8
    height: rootBar.height - 8; width: barDeco.implicitWidth
    anchors {
      top: parent.top
      left: parent.left
      topMargin: 8
      leftMargin: 8
    }
    BarDeco { id: barDeco; anchors.centerIn: parent }
  }

  Rectangle {
    id: notLeftBar
    color: "white"
    radius: 8
    height: rootBar.height - 8; width: works.implicitWidth + 24
    anchors {
      top: parent.top
      left: leftBar.right
      topMargin: 8
      leftMargin: 8
    }
    Works { id: works; anchors.centerIn: parent }
  }
}
