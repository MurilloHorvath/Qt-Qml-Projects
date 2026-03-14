import QtQuick
import Qt5Compat.GraphicalEffects

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Tutorial 38 Gamma Adjust")

    Item {
        anchors.centerIn: parent
        width: parent.width
        height: parent.height
    }

    Image {
        id: sourceImage
        source: "https://images3.alphacoders.com/589/589870.jpg"
        sourceSize: Qt.size(parent.width, parent.height)
        smooth: true
        visible: false
    }

    GammaAdjust{
        anchors.fill: sourceImage
        source: sourceImage
        gamma: 3.5 // 1 = no change
        cached: true
    }
}
