import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "."

Window {
    width: 1200; height: 600
    minimumHeight: 600; maximumHeight: 600
    minimumWidth: 1200; maximumWidth: 1200

    visible: true
    title: qsTr("Qt Car HMI")

    Component.onCompleted: window_Visibility(carMainRectangle);

    Rectangle{
        id: mainBackground
        anchors.fill: parent
        width: parent.width
        height: parent.height
        color: "#000000"
        radius: 30

        ColumnLayout{
            id: clMainControls
            spacing: 40
            anchors.verticalCenter: parent.verticalCenter

            Image {
                id: imageMainCar
                source: "Images/CarDefault.png"
                Layout.leftMargin: 20
                Layout.preferredWidth: 60
                Layout.preferredHeight: 60

                MouseArea{
                    anchors.fill: parent
                    onClicked: window_Visibility(carMainRectangle)
                }
            }

            Image {
                id: imageMainNavigation
                source: "Images/PushPinDefault.png"
                Layout.leftMargin: 20
                Layout.preferredWidth: 60
                Layout.preferredHeight: 60

                MouseArea{
                    anchors.fill: parent
                    onClicked: window_Visibility(navigationMainRectangle)
                }
            }

            Image {
                id: imageMainHome
                source: "Images/HomeDefault.png"
                Layout.leftMargin: 20
                Layout.preferredWidth: 60
                Layout.preferredHeight: 60

                MouseArea{
                    anchors.fill: parent
                    onClicked: window_Visibility(homeMainRectangle)
                }
            }

            Image {
                id: imageMainMusic
                source: "Images/MusicDefault.png"
                Layout.leftMargin: 20
                Layout.preferredWidth: 60
                Layout.preferredHeight: 60

                MouseArea{
                    anchors.fill: parent
                    onClicked: window_Visibility(musicMainRectangle)
                }
            }

            Image {
                id: imageMainMenu
                source: "Images/MenuDefault.png"
                Layout.leftMargin: 20
                Layout.preferredWidth: 60
                Layout.preferredHeight: 60

                MouseArea{
                    anchors.fill: parent
                    onClicked: window_Visibility(menuMainRectangle)
                }
            }
        }

        Rectangle{
            id: carMainRectangle
            color: "#161616"
            x: clMainControls.width + 20
            y: (parent.height / 2) - (height / 2)
            width: (parent.width - 10) - (clMainControls.width + 20)
            height: parent.height - 20
            radius: 30

            CarMainView{

            }

        }

        Rectangle{
            id: navigationMainRectangle
            color: "#161616"
            x: clMainControls.width + 20
            y: (parent.height / 2) - (height / 2)
            width: (parent.width - 10) - (clMainControls.width + 20)
            height: parent.height - 20
            radius: 30

            NavigationMainView{

            }
        }

        Rectangle{
            id: homeMainRectangle
            color: "#161616"
            x: clMainControls.width + 20
            y: (parent.height / 2) - (height / 2)
            width: (parent.width - 10) - (clMainControls.width + 20)
            height: parent.height - 20
            radius: 30
        }

        Rectangle{
            id: musicMainRectangle
            color: "#161616"
            x: clMainControls.width + 20
            y: (parent.height / 2) - (height / 2)
            width: (parent.width - 10) - (clMainControls.width + 20)
            height: parent.height - 20
            radius: 30
        }

        Rectangle{
            id: menuMainRectangle
            color: "#161616"
            x: clMainControls.width + 20
            y: (parent.height / 2) - (height / 2)
            width: (parent.width - 10) - (clMainControls.width + 20)
            height: parent.height - 20
            radius: 30
        }
    }

    function window_Visibility(item){
        if(item === carMainRectangle){
            carMainRectangle.z = 1
            carMainRectangle.enabled = true
            imageMainCar.source = "Images/Car.png"
        } else {
            carMainRectangle.z = 0
            carMainRectangle.enabled = false
            imageMainCar.source = "Images/CarDefault.png"
        }
        if(item === navigationMainRectangle){
            navigationMainRectangle.z = 1
            navigationMainRectangle.enabled = true
            imageMainNavigation.source = "Images/PushPin.png"
        } else {
            navigationMainRectangle.z = 0
            navigationMainRectangle.enabled = false
            imageMainNavigation.source = "Images/PushPinDefault.png"
        }
        if(item === homeMainRectangle){
            homeMainRectangle.z = 1
            homeMainRectangle.enabled = true
            imageMainHome.source = "Images/Home.png"
        } else {
            homeMainRectangle.z = 0
            homeMainRectangle.enabled = false
            imageMainHome.source = "Images/HomeDefault.png"
        }
        if(item === musicMainRectangle){
            musicMainRectangle.z = 1
            musicMainRectangle.enabled = true
            imageMainMusic.source = "Images/Music.png"
        } else {
            musicMainRectangle.z = 0
            musicMainRectangle.enabled = false
            imageMainMusic.source = "Images/MusicDefault.png"
        }
        if(item === menuMainRectangle){
            menuMainRectangle.z = 1
            menuMainRectangle.enabled = true
            imageMainMenu.source = "Images/Menu.png"
        } else {
            menuMainRectangle.z = 0
            menuMainRectangle.enabled = false
            imageMainMenu.source = "Images/MenuDefault.png"
        }
    }
}
