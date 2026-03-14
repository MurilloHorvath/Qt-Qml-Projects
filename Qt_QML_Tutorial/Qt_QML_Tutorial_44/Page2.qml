import QtQuick

Rectangle{
    width: 500
    height: 300
    color: "#349800"
    Text {
        anchors.centerIn: parent
        id: page2Text
        text: qsTr("Page 2")
        font.pointSize: 32
        color: "white"
    }
}
