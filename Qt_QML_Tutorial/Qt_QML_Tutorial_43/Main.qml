import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window
import Qt.labs.lottieqt

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Tutorial 42 Lottie Animation Demo")

    Rectangle{
       id: myRect
       width: 400
       height: 400
       border.color: "#FF0000"
       anchors.centerIn: parent

       LottieAnimation{
           id: lottieId
           anchors.centerIn: myRect
           source: "file:/home/skydrones/Desktop/Murillo_SD/qt-qml/Qt_QML_Tutorial_43/3D Website Launch.json"
           loops: Animation.Infinite
           quality: LottieAnimation.HighQuality
           autoPlay: false

           onStatusChanged: {
               if (status === LottieAnimation.Ready){
                   scale = Math.min(parent.height/height, parent.width/width)
                   frameRate = 100
               }
           }
       }
    }

    RowLayout{
        Button{
            width: 100
            height: 100
            text: "Play"
            onClicked: {
                lottieId.play()
            }
        }

        Button{
            width: 100
            height: 100
            text: "Stop"
            onClicked: {
                lottieId.stop()
            }
        }

        Button{
            width: 100
            height: 100
            text: "Pause"
            onClicked: {
                lottieId.pause()
            }
        }
    }
}

//lottiefiles site, site que possui gifs para baixar em formato JSON, facilitando a inclusão de animações na aplicação
