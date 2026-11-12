import QtQuick 2.0
import Sailfish.Silica 1.0

Page {
    id: queuePage

    SilicaListView {
        id: queueList

        anchors.fill: parent
        anchors.bottomMargin: Theme.itemSizeLarge

        clip: true
        model: currentPlayListModel.rowCount

        header: PageHeader {
            title: qsTr("Очередь") + " (" +
                   currentPlayListModel.rowCount + ")"
        }

        delegate: ListItem {
            id: trackItem

            width: queueList.width
            contentHeight: Theme.itemSizeMedium

            property var queueTrack:
                currentPlayListModel.getTrack(index)

            property bool isCurrent:
                index === currentPlayListModel.currentIndex

            Rectangle {
                anchors.fill: parent
                color: Theme.highlightBackgroundColor
                opacity: trackItem.isCurrent ? 0.2 : 0
            }

            Column {
                anchors {
                    left: parent.left
                    leftMargin: Theme.paddingLarge
                    right: playingIndicator.left
                    rightMargin: Theme.paddingMedium
                    verticalCenter: parent.verticalCenter
                }

                spacing: Theme.paddingSmall

                Label {
                    width: parent.width
                    color: trackItem.isCurrent
                           ? Theme.highlightColor
                           : Theme.primaryColor

                    font.bold: trackItem.isCurrent
                    elide: Text.ElideRight

                    text: queueTrack ? queueTrack.title : ""
                }

                Label {
                    width: parent.width
                    color: Theme.secondaryColor
                    font.pixelSize: Theme.fontSizeSmall
                    elide: Text.ElideRight

                    text: queueTrack &&
                          queueTrack.artists.length > 0
                          ? queueTrack.artists[0].name
                          : ""
                }
            }

            Label {
                id: playingIndicator

                width: Theme.itemSizeMedium

                anchors {
                    right: parent.right
                    verticalCenter: parent.verticalCenter
                }

                horizontalAlignment: Text.AlignHCenter

                text: trackItem.isCurrent ? "\u25B6" : ""
                color: Theme.highlightColor
            }
            onClicked: {
                if (!queueTrack)
                    return

                console.log("Queue selected:", index)

                if (index !== currentPlayListModel.currentIndex) {
                    rootAudio.stop()
                    currentPlayListModel.currentIndex = index
                }

                pageStack.pop()
            }
        }

        VerticalScrollDecorator {}
    }
}
