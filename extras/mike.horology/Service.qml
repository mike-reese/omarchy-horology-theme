import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.Commons as Commons

Item {
  id: root

  readonly property string nativeLayer: "org.omarchy.screensaver"
  readonly property bool themed: Commons.Color.pick("lock.monogram", "") === "sheared-didone"
  property var outputs: []

  onThemedChanged: {
    if (!themed) outputs = []
    else rescan.restart()
  }
  Component.onCompleted: if (themed) rescan.restart()

  Connections {
    target: Hyprland
    enabled: root.themed
    function onRawEvent(event) {
      if (event.name !== "openlayer" && event.name !== "closelayer") return
      if (event.data !== root.nativeLayer) return
      if (event.name === "closelayer") root.outputs = []
      rescan.restart()
    }
  }

  Timer {
    id: rescan
    interval: 16
    onTriggered: {
      if (layers.running) restart()
      else if (root.themed) layers.running = true
    }
  }

  Timer {
    interval: 3000
    running: root.outputs.length > 0
    repeat: true
    onTriggered: rescan.restart()
  }

  Process {
    id: layers
    command: ["hyprctl", "-j", "layers"]
    stdout: StdioCollector {
      id: listing
      waitForEnd: true
    }
    onExited: function(code) {
      if (code || !root.themed || rescan.running) {
        root.outputs = []
        return
      }
      try {
        const displays = JSON.parse(listing.text)
        root.outputs = Object.keys(displays).filter(name =>
          Object.values(displays[name].levels).some(level =>
            level.some(layer => layer.namespace === root.nativeLayer)))
      } catch (_) {
        root.outputs = []
      }
    }
  }

  Variants {
    model: Quickshell.screens.filter(s => root.outputs.indexOf(s.name) !== -1)

    PanelWindow {
      id: panel
      required property var modelData
      screen: modelData
      anchors { top: true; bottom: true; left: true; right: true }
      exclusionMode: ExclusionMode.Ignore
      WlrLayershell.namespace: "horology-dial"
      WlrLayershell.layer: WlrLayer.Overlay
      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
      mask: Region {}
      color: Commons.Color.background

      Dial {
        id: dial
        anchors.centerIn: parent
        anchors.horizontalCenterOffset: Commons.Style.reduceMotion ? 0 : Math.round(width * .045 * Math.sin(elapsed * 2 * Math.PI / 150))
        anchors.verticalCenterOffset: Commons.Style.reduceMotion ? 0 : Math.round(height * .025 * Math.sin(elapsed * 2 * Math.PI / 90))
        width: Math.round(Math.min(parent.width, parent.height) * 0.20) * 2
        height: width
      }
    }
  }
}
