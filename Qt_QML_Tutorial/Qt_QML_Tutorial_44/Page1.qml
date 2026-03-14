import QtQuick

Rectangle{
    width: 500
    height: 300
    color: "#3498db"
    Text {
        anchors.centerIn: parent
        id: page1Text
        text: qsTr("Page 1")
        font.pointSize: 32
        color: "white"
    }
}
