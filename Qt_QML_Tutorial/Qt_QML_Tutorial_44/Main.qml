import QtQuick
import QtQuick.Controls

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Tutorial 44 Page Transtions Animation")

    property string transitiontype: "none"
    property int currentpage: 0

    Transitions {
        id: trans
    }

    Column{
        anchors.fill: parent
        spacing: 10
        padding: 10

        Row{
            spacing: 8
            Button{
                text: "Slide"
                onClicked: {
                    transitiontype = "slide"
                    currentpage = (currentpage === 0 ? 1 : 0)
                }
            }

            Button{
                text: "Fade"
                onClicked: {
                    transitiontype = "fade"
                    currentpage = (currentpage === 0 ? 1 : 0)
                }
            }

            Button{
                text: "Scale"
                onClicked: {
                    transitiontype = "scale"
                    currentpage = (currentpage === 0 ? 1 : 0)
                }
            }

            Button{
                text: "Cube"
                onClicked: {
                    transitiontype = "cube"
                    currentpage = (currentpage === 0 ? 1 : 0)
                }
            }

            Button{
                text: "Parallax"
                onClicked: {
                    transitiontype = "parallax"
                    currentpage = (currentpage === 0 ? 1 : 0)
                }
            }
        }

        Loader{
            id: loader
            source: currentpage === 0 ? "Page1.qml" : "Page2.qml"
            width: parent.width - 20
            height: parent.height - 60
        }

        states: [
            State {
                name: "Page1";
               when: currentpage === 0
            },
            State {
                name: "Page2";
               when: currentpage === 1
            }

        ]

        transitions: Transition {
            ScriptAction{
                script: {
                    if (loader.item){
                        trans.play(transitiontype, loader.item)
                    }
                }
            }

        }
    }
}
