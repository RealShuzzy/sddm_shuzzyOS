import QtQuick 2.15
import QtGraphicalEffects 1.15
import SddmComponents 2.0 as SDDM

Rectangle {
  property url source: ""

  id: root
  color: "#000000"
  anchors.fill: parent

  SDDM.Background {
    id: image
    anchors.fill: parent
    fillMode: Image.PreserveAspectCrop
    source: root.source
  }

  Rectangle {
    id: blur_area
    anchors.centerIn: parent
    width: parent.width / 3
    height: parent.height
  }

  ShaderEffectSource {
    id: blur_image
    sourceItem: image
    sourceRect: Qt.rect(blur_area.x, blur_area.y, blur_area.width, blur_area.height)
  }

  FastBlur {
    id: blur
    anchors.fill: blur_area
    source: blur_image
    radius: 64
  }

}

