import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Tutorial 42 Animated Progress Bar")

    Rectangle{
        anchors.centerIn: parent
        width: 320
        height: 200
        color: "black"

        Rectangle{
            id: progressBackground
            width: 300
            height: 30
            anchors.verticalCenter: parent.verticalCenter
            anchors.horizontalCenter: parent.horizontalCenter
            color: "#e0e0e0"
            radius: 15
            z: 0

            Rectangle{
                id: progressBar
                width: 0
                height: parent.height
                radius: 15
                color: "#00ffff"
                smooth: true
                z: 1
            }

            Text {
                anchors.centerIn: parent
                text: Math.round((progressBar.width / progressBackground.width)*100) + "%"
                font.pointSize: 15
                font.bold: true
                color: "black"
                z:3
            }

            Glow{
                id: glowEffect
                anchors.fill: progressBar
                source: progressBar
                radius: 6
                color: "#FF00ffca"
                samples: 2
                spread: 0.1
                visible: true
                opacity: 0.0
            }
        }

        Button{
            text: "Start"
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: progressBackground.bottom
            anchors.topMargin: 20

            onClicked: {
                progressBar.width = 0
                progressAnim.start()
            }
        }

        ParallelAnimation{
            id: progressAnim

            NumberAnimation{
                target: progressBar
                property: "width"
                to: 300
                duration: 2000
                easing.type: Easing.OutBounce
            }

            NumberAnimation{
              target: glowEffect
              property: "opacity"
              from: 0.0
              to: 1.0
              duration: 500
              easing.type: Easing.InOutQuad
            }
        }
    }
}
