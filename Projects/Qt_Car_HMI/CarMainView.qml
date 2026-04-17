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
            if(isrpmstartedinforward){
                rpmValue = rpmValue + 1
                rpmendDegree = rpmstartDegree + rpmValue
                if(rpmValue >= 70) isrpmstartedinforward = false
            } else if(isrpmstartedinforward === false){
                rpmValue = rpmValue - 1
                rpmendDegree = rpmendDegree - 1
                if(rpmValue <= 0) isrpmstartedinforward = true
            }

            if(isspeedstartedinforward){
                speedValue = speedValue + 1
                if(speedValue >= 270) isspeedstartedinforward = false
            } else if(isspeedstartedinforward === false){
                speedValue = speedValue - 1
                if(speedValue <= 0) isspeedstartedinforward = true
            }

            if((initspeedDegreevalue + speedValue) > 300){
                finalspeedEndDegreevalue = (initspeedDegreevalue + speedValue) - 360
                if(finalspeedEndDegreevalue > 45) finalspeedEndDegreevalue = 45
            } else{
                finalspeedEndDegreevalue = (initspeedDegreevalue + speedValue)
            }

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

                    //Fual Ending Curves 1
                    ctx.strokeStyle = "#22AFFB";
                    ctx.lineWidth = 25;
                    ctx.beginPath();
                    ctx.arc(parent.width - (620), (parent.height / 2), 400, degreesToRadians(325), degreesToRadians(35));
                    ctx.stroke();

                    //Fual Ending Curves 2
                    ctx.strokeStyle = "#FFFFFF";
                    ctx.lineWidth = 25;
                    ctx.beginPath();
                    ctx.arc(parent.width - (620), (parent.height / 2), 400, degreesToRadians(fualmodestartDegree), degreesToRadians(fualmodeendDegree));
                    ctx.stroke();

                    //Fual Indication Curves 1
                    ctx.strokeStyle = "#FFFFFF";
                    ctx.lineWidth = 3;
                    ctx.beginPath();
                    ctx.arc(parent.width - (600), (parent.height / 2), 400, degreesToRadians(323), degreesToRadians(37));
                    ctx.stroke();

                    //Center Line 1
                    ctx.strokeStyle = "#FFFFFF";
                    ctx.lineWidth = 5;
                    ctx.beginPath();
                    ctx.moveTo(440,180);
                    ctx.lineTo(640,180);
                    ctx.stroke();

                    //Center Line 2
                    ctx.strokeStyle = "#FFFFFF";
                    ctx.lineWidth = 5;
                    ctx.beginPath();
                    ctx.moveTo(440,300);
                    ctx.lineTo(640,300);
                    ctx.stroke();
                }
            }

            Text {
                id: speedDataText
                x: 455
                y:(parent.height / 2) - 60
                text: speedValue.toString() > 270 ? (270).toString() : speedValue.toString()
                color: "#FFFFFF"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 90
                font.letterSpacing: 1.5
                layer.enabled: true
                width: 180
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                layer.effect: DropShadow{
                    verticalOffset: 5
                    color: "#0C5681"
                    radius: 7
                    samples: 1
                    opacity: 1
                }
            }

            Text {
                id: unitDataText
                x: 490
                y: (parent.height / 2) + 60
                text: "mph"
                color: "#FFFFFF"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 45
                font.letterSpacing: 1.5
                layer.enabled: true
                layer.effect: DropShadow{
                    verticalOffset: 5
                    color: "#0c5681"
                    radius: 7
                    samples: 1
                    opacity: 1
                }
            }

            Text {
                id: pDataText
                x: 410
                y:(parent.height / 2) + 160
                text: "P"
                color: "#22affb"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 20
                font.letterSpacing: 1.5
            }

            Text {
                id: rDataText
                x: 450
                y:(parent.height / 2) + 160
                text: "R"
                color: "#22affb"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 20
                font.letterSpacing: 1.5
            }

            Text {
                id: dDataText
                x: 515
                y:(parent.height / 2) + 115
                text: "D"
                color: "#FFFFFF"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 90
                font.letterSpacing: 1.5
            }

            Text {
                id: nDataText
                x: 620
                y:(parent.height / 2) + 160
                text: "N"
                color: "#22affb"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 20
                font.letterSpacing: 1.5
            }

            Text {
                id: lDataText
                x: 660
                y:(parent.height / 2) + 160
                text: "R"
                color: "#22affb"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 20
                font.letterSpacing: 1.5
            }

            Text {
                id: fullDataText
                x: 860
                y: 20
                text: "FULL"
                color: "#22affb"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 30
                font.letterSpacing: 1.5
            }

            Text {
                id: halfDataText
                x: 900
                y: 225
                text: "HALF"
                color: "#22affb"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 30
                font.letterSpacing: 1.5
            }

            Text {
                id: emptyDataText
                x: 860
                y: 400
                text: "EMPTY"
                color: "#22affb"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 30
                font.letterSpacing: 1.5
            }

            Text {
                id: r1DataText
                x: 200
                y: 410
                text: "1"
                color: "#22affb"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 30
                font.letterSpacing: 1.5
            }

            Text {
                id: r2DataText
                x: 160
                y: 305
                text: "2"
                color: "#22affb"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 30
                font.letterSpacing: 1.5
            }

            Text {
                id: r3DataText
                x: 140
                y: 204
                text: "3"
                color: "#22affb"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 30
                font.letterSpacing: 1.5
            }

            Text {
                id: r4DataText
                x: 160
                y: 100
                text: "4"
                color: "#22affb"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 30
                font.letterSpacing: 1.5
            }

            Text {
                id: r5DataText
                x: 200
                y: 10
                text: "5"
                color: "#22affb"
                font.bold: true
                font.family: "Monospace"
                font.pixelSize: 30
                font.letterSpacing: 1.5
            }
        }
    }
}
