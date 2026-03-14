import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: cardItem
    width: 300
    height: 400

    property bool isFlippingRunning: false
    property bool isflipped: false
    property int lastSuitIndex: 0
    property int currentSuitIndex: 0

    function currentSuit(index){
        switch(index){
            case 0: return "\u2660"
            case 1: return "\u2665"
            case 2: return "\u2666"
            case 3: return "\u2663"
            default: return ""
        }
    }

    function currentSuitColor(index){
        switch(index){
            case 0: return "#000000"
            case 1: return "#FF0000"
            case 2: return "#FF0000"
            case 3: return "#000000"
            default: return ""
        }
    }

    Rectangle{
        id: card
        width: parent.width
        height: parent.height
        radius: 10

        transform: Rotation{
            id: yRotation
            origin.x: card.width / 2
            origin.y: card.height / 2

            axis{x:1; y:1; z:1}
            angle: 0
        }

        Item{
            id: cardDesign
            visible: true
            anchors.fill: parent

            Rectangle{
                anchors.fill: parent
                color: "white"
                border.color: "black"
                radius: 10
            }

            ColumnLayout{
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.margins: 10

                Text {
                    text: qsTr("A")
                    font.pointSize: 24
                    color: isFlippingRunning === false ?  currentSuitColor(currentSuitIndex) : currentSuitColor(lastSuitIndex)
                }

                Text {
                    text: isFlippingRunning === false ?  currentSuit(currentSuitIndex) : currentSuit(lastSuitIndex)
                    color: isFlippingRunning === false ?  currentSuitColor(currentSuitIndex) : currentSuitColor(lastSuitIndex)
                    font.pointSize: 24
                }
            }

            Text {
                anchors.centerIn: parent
                text: isFlippingRunning === false ?  currentSuit(currentSuitIndex) : currentSuit(lastSuitIndex)
                color: isFlippingRunning === false ?  currentSuitColor(currentSuitIndex) : currentSuitColor(lastSuitIndex)
                font.pointSize: 200
            }

            ColumnLayout{
                anchors.bottom: parent.bottom
                anchors.right: parent.right
                anchors.margins: 10
                rotation: 180
                transformOrigin: Item.center

                Text {
                    text: qsTr("A")
                    font.pointSize: 24
                    color: isFlippingRunning === false ?  currentSuitColor(currentSuitIndex) : currentSuitColor(lastSuitIndex)
                }

                Text {
                    text: isFlippingRunning === false ?  currentSuit(currentSuitIndex) : currentSuit(lastSuitIndex)
                    color: isFlippingRunning === false ?  currentSuitColor(currentSuitIndex) : currentSuitColor(lastSuitIndex)
                    font.pointSize: 24
                }
            }
        }

        states: State{
            name: "isflipped"
            when: cardItem.isflipped
            PropertyChanges {
                target: yRotation
                angle: 180
            }
        }

        transitions: Transition{
            from: ""
            to: "isflipped"
            reversible: false

            NumberAnimation{
                target: yRotation
                property: "angle"
                duration: 1000
                easing.type: easing.InOutQuad
            }

            onRunningChanged: {
                if (running === false)
                {
                    cardItem.isflipped = false
                    cardItem.isFlippingRunning = false
                    yRotation.angle = 0
                }
            }
        }

        MouseArea{
            anchors.fill: parent
            onClicked:{
                lastSuitIndex = currentSuitIndex
                currentSuitIndex = currentSuitIndex + 1
                if (currentSuitIndex >= 4) currentSuitIndex = 0

                cardItem.isflipped = true
                cardItem.isFlippingRunning = true
            }
        }
    }
}
