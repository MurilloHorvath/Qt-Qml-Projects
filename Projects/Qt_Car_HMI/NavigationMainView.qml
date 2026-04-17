import QtQuick
import QtLocation
import QtPositioning

Item {
    id: navigationMainView
    anchors.fill: parent
    width: parent.width
    height: parent.height

    Plugin {
        id: mapPlugin
        name: "osm"
    }

    PlaceSearchModel{
        id: searchModel

        plugin: mapPlugin

        searchTerm: "food"
        searchArea: Qt.Positioning.circle(startCoordinate, 5000 /* 5 km radius */ );

        Component.onCompleted: update()
    }

    ListView{
        anchors.fill: parent
        model: searchModel
        delegate: Component {
            Row {
                spacing: 5
                //Marker { height: parent.height }
                Column {
                    Text { text: title; font.bold: true}
                    Text { text: place.location.address.text }
                }
            }
        }
    }

}
