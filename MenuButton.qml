// Derived from the Omarchy 4.0.4 shell sources with the glass patches applied.
import QtQuick
import qs.Ui

BarWidget {
  id: root
  moduleName: "kitsuneforgering.glass"

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "\ue900"
    fontFamily: "omarchy"
    horizontalMargin: 7.5
    onPressed: function(button) {
      if (!root.bar) return
      if (button === Qt.RightButton) root.bar.run("xdg-terminal-exec")
      else root.bar.run("omarchy-shell shell toggle kitsuneforgering.glass '{\"menu\":\"root\"}'")
    }
  }
}
