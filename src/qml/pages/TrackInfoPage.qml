import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: infoPage

    property string trackTitle: ""
    property string artistName: ""
    property string albumName: ""
    property string coverUrl: ""
    property int durationMs: 0

    function formatTime(ms) {
        if (ms <= 0)
            return "Неизвестно"

        var seconds = Math.floor(ms / 1000)
        var minutes = Math.floor(seconds / 60)

        return minutes + ":" +
               ("0" + (seconds % 60)).slice(-2)
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: infoColumn.height + Theme.paddingLarge

        Column {
            id: infoColumn

            width: parent.width
            spacing: Theme.paddingLarge

            PageHeader {
                title: "О композиции"
            }

            Image {
                width: Math.min(
                    infoPage.width - Theme.paddingLarge * 2,
                    400
                )
                height: width

                anchors.horizontalCenter: parent.horizontalCenter

                source: infoPage.coverUrl
                fillMode: Image.PreserveAspectFit
                visible: source != ""
            }

            Label {
                width: parent.width - Theme.paddingLarge * 2
                anchors.horizontalCenter: parent.horizontalCenter

                text: infoPage.trackTitle
                font.pixelSize: Theme.fontSizeLarge
                font.bold: true
                color: Theme.highlightColor
                wrapMode: Text.WordWrap
            }

            Label {
                width: parent.width - Theme.paddingLarge * 2
                anchors.horizontalCenter: parent.horizontalCenter

                text: "Исполнитель: " + infoPage.artistName
                color: Theme.primaryColor
                wrapMode: Text.WordWrap
            }

            Label {
                width: parent.width - Theme.paddingLarge * 2
                anchors.horizontalCenter: parent.horizontalCenter

                text: "Альбом: " + infoPage.albumName
                color: Theme.primaryColor
                wrapMode: Text.WordWrap
            }

            Label {
                width: parent.width - Theme.paddingLarge * 2
                anchors.horizontalCenter: parent.horizontalCenter

                text: "Длительность: " +
                      infoPage.formatTime(infoPage.durationMs)

                color: Theme.secondaryColor
            }
        }

        VerticalScrollDecorator {}
    }
}
