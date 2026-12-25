import QtQuick
import QtQuick.Effects
import Quickshell
import qs.Commons

Item {
  id: dial
  readonly property real unit: width / 320
  readonly property int second: clock.seconds
  readonly property int elapsed: clock.hours * 3600 + clock.minutes * 60 + clock.seconds

  SystemClock {
    id: clock
    enabled: dial.visible
    precision: SystemClock.Seconds
  }

  Rectangle {
    anchors.centerIn: parent
    width: parent.width
    height: width
    radius: width / 2
    color: "#12161D"
    border.color: "#5E6778"
    border.width: 1
    antialiasing: true
  }
  Rectangle {
    anchors.centerIn: parent
    width: parent.width * 0.94375
    height: width
    radius: width / 2
    color: "transparent"
    border.color: "#2A3242"
    border.width: 1
    antialiasing: true
  }
  Image {
    id: engraving
    anchors.centerIn: parent
    width: Math.round(dial.width / 2) * 2
    height: width
    source: "orbit.svg"
    sourceSize: Qt.size(width * 2, height * 2)
    opacity: 0.68
    layer.enabled: true
    layer.effect: MultiEffect {
      maskEnabled: true
      maskSource: aperture
    }
  }
  Rectangle {
    id: aperture
    anchors.fill: engraving
    color: "transparent"
    visible: false
    layer.enabled: true
    Rectangle {
      anchors.centerIn: parent
      width: dial.width * 0.75
      height: width
      radius: width / 2
      color: "white"
      antialiasing: true
    }
  }
  Rectangle {
    anchors.centerIn: parent
    width: parent.width * 0.586
    height: width
    radius: width / 2
    color: "#12161D"
    border.color: "#2A3242"
    border.width: 1
    antialiasing: true
  }
  Repeater {
    model: 60
    Item {
      required property int index
      readonly property bool hour: index % 5 === 0
      readonly property bool cardinal: index % 15 === 0
      anchors.fill: parent
      rotation: index * 6
      Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        y: Math.round(16 * dial.unit)
        width: (parent.cardinal ? 3 : parent.hour ? 2 : 1) * Math.max(1, dial.unit)
        height: Math.round((parent.cardinal ? 18 : parent.hour ? 13 : 6) * dial.unit)
        color: parent.hour ? "#F1F3F8" : "#9099AD"
        antialiasing: true
      }
    }
  }
  Rectangle {
    anchors.centerIn: parent
    width: parent.width * 0.75
    height: width
    radius: width / 2
    color: "transparent"
    border.color: "#2A3242"
    border.width: 1
    antialiasing: true
  }
  Image {
    width: Math.round(dial.width * 0.45 / 16) * 16
    height: width
    anchors.centerIn: parent
    source: "sheared-didone-dark.svg"
    sourceSize: Qt.size(width, height)
    fillMode: Image.PreserveAspectFit
  }
  Item {
    anchors.fill: parent
    rotation: 6 * dial.second
    Behavior on rotation {
      enabled: !Style.reduceMotion
      RotationAnimation {
        direction: RotationAnimation.Shortest
        duration: Style.duration(140)
        easing.type: Easing.OutCubic
      }
    }
    Rectangle {
      anchors.horizontalCenter: parent.horizontalCenter
      y: -4 * dial.unit
      width: Math.max(3, Math.round(3.5 * dial.unit))
      height: 37 * dial.unit
      color: "#E5193B"
      antialiasing: true
    }
  }
}
