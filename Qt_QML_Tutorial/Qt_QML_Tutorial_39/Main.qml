import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Tutorial 39 Image Zoom Gallery with Animation")

    property int thumbnailSize: 150
    property bool isImageZommed: false
    property var selectedImage: ""

    ListModel{
        id: imageModel
        ListElement { source: "https://cdn.shopify.com/s/files/1/0583/4820/8201/files/Picture4_480x480.png" }
        ListElement { source: "https://cdn.shopify.com/s/files/1/0583/4820/8201/files/Picture16_480x480.png" }
        ListElement { source: "https://i.pinimg.com/474x/b9/36/04/b93604642ae3e7dad3a46c114e41e2b7.jpg" }
        ListElement { source: "https://i.scdn.co/image/ab67616d0000b273cfeae645958e9248abff0710" }
        ListElement { source: "https://www.videojeeves.com/blog/wp-content/uploads/2024/02/image-25.png" }
    }

    GridView{
        id: gallery
        anchors.fill: parent
        cellWidth: thumbnailSize
        cellHeight: thumbnailSize
        model: imageModel
        delegate: Item {
            width: thumbnailSize
            height: thumbnailSize

            Image {
                id: thumb
                anchors.fill: parent
                source: model.source
                fillMode: Image.PreserveAspectFit
            }

            MouseArea{
                anchors.fill: parent

                onClicked: {
                    isImageZommed = true
                    selectedImage = model.source
                }
            }
        }
    }

    Image {
        id: zoomedImage
        source: selectedImage
        visible: isImageZommed
        anchors.centerIn: parent
        fillMode: Image.PreserveAspectFit
        width: isImageZommed ? parent.width : thumbnailSize
        height: isImageZommed ? parent.height : thumbnailSize
        opacity: isImageZommed ? 1.0 : 0.0
        z: 10

        Behavior on width { NumberAnimation { duration: 400; easing.type: Easing.InOutQuad }}
        Behavior on height { NumberAnimation { duration: 400; easing.type: Easing.InOutQuad }}
        Behavior on opacity { NumberAnimation { duration: 300 }}

        MouseArea{
            anchors.fill: parent
            onClicked: isImageZommed = false
        }
    }

    Rectangle{
        anchors.fill: parent
        color: "black"
        opacity: isImageZommed ? 0.4 : 0.0
        z: 9

        Behavior on opacity { NumberAnimation { duration: 300 }}
    }
}
