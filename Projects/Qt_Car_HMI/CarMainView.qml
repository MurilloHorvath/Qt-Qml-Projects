import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import QtQuick.Shapes
import QtCore
import QtQuick.Controls.Basic
import Qt5Compat.GraphicalEffects

Item {
    id: carMainView
    anchors.fill: parent
    width: parent.width
    height: parent.height

    function degreesToRadians(degrees) {
        return degrees * Math.PI / 180;
    }

    property int state: 1
    property int rpmValue: 0
    property int rpmstartDegree: 145
    property int rpmendDegree: 159
    property bool isrpmstartedinforward: true

    property int fualmodestartDegree: 325
    property int fualmodeendDegree: 348

    property int speedValue: 0
    property int initspeedDegreevalue: 135
    property int finalspeedEndDegreevalue: 0
    property bool isspeedstartedinforward: true

    Timer{
        interval: 10
        running: true
        repeat: true

        onTriggered:{
            canvas.requestPaint();

        }
    }

    Rectangle{
        id: carMainBackground
        anchors.fill: parent
        width: parent.width
        height: parent.height
        color: "#161616"
        radius: 30

        Rectangle{
            x: 0
            y: (parent.height - height) / 2
            width: parent.width
            height: (parent.height - 100)
            color: "#161616"
            radius: 30

            Canvas{
                id: canvas
                anchors.fill: parent
                width: parent.width
                height: parent.height

                onPaint: {
                    var ctx = getContext("2d");

                    ctx.clearRect(0, 0, width, height);

                    //RPM Starting Curves 1
                    ctx.strokeStyle = "#FFFFFF";
                    ctx.lineWidth = 3;
                    ctx.beginPath();
                    ctx.arc(600, (parent.height / 2), 400, degreesToRadians(143), degreesToRadians(217));
                    ctx.stroke();

                    //RPM Startting Curves 2
                    ctx.strokeStyle = "#22AFFB";
                    ctx.lineWidth = 25;
                    ctx.beginPath();
                    ctx.arc(620, (parent.height / 2), 400, degreesToRadians(rpmstartDegree), degreesToRadians(rpmendDegree));
                    ctx.stroke();

                    //Speed Middle Curve 1
                    ctx.strokeStyle = "#FFFFFF";
                    ctx.lineWidth = 20;
                    ctx.beginPath();
                    ctx.arc(540, (parent.height / 2), 230, degreesToRadians(135), degreesToRadians(45));
                    ctx.stroke();

                    if((initspeedDegreevalue + speedValue) > 360){
                        finalspeedEndDegreevalue = (initspeedDegreevalue + speedValue) - 360
                        if (finalspeedEndDegreevalue > 45) finalspeedEndDegreevalue = 45
                    } else{
                        finalspeedEndDegreevalue = (initspeedDegreevalue + speedValue)
                    }

                    //Speed Middle Curve 2
                    ctx.strokeStyle = "#22AFFB";
                    ctx.lineWidth = 20;
                    ctx.beginPath();
                    ctx.arc(540, (parent.height / 2), 200, degreesToRadians(initspeedDegreevalue), degreesToRadians(finalspeedEndDegreevalue));
                    ctx.stroke();

                    //Speed Middle Curve 3
                    ctx.strokeStyle = "#FFFFFF"
                    ctx.lineWidth = 5;
                    ctx.beginPath();
                    ctx.arc(540, (parent.height / 2), 175, degreesToRadians(135), degreesToRadians(45));
                    ctx.stroke();

                    //Fual Ending Curves
                }
            }
        }
    }
}
