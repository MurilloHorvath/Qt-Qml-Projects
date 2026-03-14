import QtQuick

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Tutorial 41 Card Flipping Animation")

    Rectangle{
        width: 300
        height: 400
        anchors.centerIn: parent

        CardFlip{
            anchors.fill: parent
        }
    }
}
