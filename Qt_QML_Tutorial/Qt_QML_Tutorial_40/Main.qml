import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Window {
    width: 800
    height: 600
    visible: true
    title: qsTr("Tutorial 40 Navigation Drawer Slide Animation")

    property bool isDrawerOpen: false

    Rectangle{
        anchors.fill: parent
        color: "black"
        opacity: isDrawerOpen ? 0.4 : 0.0
        visible: isDrawerOpen
        z:1

        Behavior on opacity { NumberAnimation {duration: 300}}

        MouseArea{
            anchors.fill: parent
            onClicked: isDrawerOpen = false
        }
    }

    Rectangle{
        id: drawer
        width: 300
        height: parent.height
        color: "#ff0000"
        z:2
        x: isDrawerOpen ? 0 : -width

        Behavior on x { NumberAnimation { duration: 300; easing.type: Easing.InOutQuad }}

        ColumnLayout{
            anchors.fill: parent
            anchors.margins: 30
            spacing: 10

            Label { text: "Menu"; font.pointSize: 15; font.bold: true; color: "white"}
            Button {text: "Home"}
            Button {text: "About Us"}
            Button {text: "Settings"}
            Button {text: "Contact"}

        }
    }

    Rectangle{
        anchors.fill: parent
        color: "#f0f0f0"
        z: 0

        Button{
            text: isDrawerOpen ? "Close Menu" : "Open Menu"
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.margins: 30
            onClicked: isDrawerOpen = !isDrawerOpen
        }

        Text {
            anchors.centerIn: parent
            text: qsTr("Main Content Area")
            font.pointSize: 25
        }
    }
}
