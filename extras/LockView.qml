import QtQuick
import qs.Commons as Commons
import "file:///usr/share/omarchy/shell/plugins/lock" as Stock

Stock.LockView {
  id: view
  readonly property bool horology: Commons.Color.pick("lock.monogram", "") === "sheared-didone"

  Binding {
    target: view
    property: "backgroundPath"
    when: view.horology
    value: ""
    restoreMode: Binding.RestoreBindingOrValue
  }

  Loader {
    active: view.horology && view.loadBackground && view.height >= 440 && view.width >= 420
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottom: parent.verticalCenter
    anchors.bottomMargin: Math.round(view.fieldHeight / 2 + Math.min(52, view.height * 0.04))
    width: Math.round(Math.min(320, view.height * 0.242, view.width * 0.42) / 2) * 2
    height: width
    source: "../mike.horology/Dial.qml"
  }
}
