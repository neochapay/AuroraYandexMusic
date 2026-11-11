import QtQuick 2.0
import Sailfish.Silica 1.0

import QtMultimedia 5.6

Rectangle{
    id: bigPlayer
    function formatTime(milliseconds) {
        if (!isFinite(milliseconds) || milliseconds < 0)
            return "0:00"

        var seconds = Math.floor(milliseconds / 1000)
        var minutes = Math.floor(seconds / 60)
        var remaining = seconds % 60

        return minutes + ":" + ("0" + remaining).slice(-2)
    }
    width: parent.width
    height: mainPlayer.parent.height
    color: "black"
    visible: !littlePlayer.visible

    Connections{
        target: currentPlayListModel
        onCurrentIndexChanged: {
            if(currentPlayListModel.rowCount > 0) {
                var track = currentPlayListModel.getCurrentTrack();
                if(track == null) {
                    return
                }
                bigPlayerTitleLabel.text = track.title
                bigPlayerArtistLabel.text = track.artists[0].name
                if(track.albums[0].coverUri != "") {
                    bigPlayerTrackCover.source = "https://"+track.albums[0].coverUri.replace("%%", "400x400")
                }
                if(track.artists[0].coverUri != "") {
                    bigPlayerInfoItemArtistCover.source = "https://"+track.artists[0].coverUri.replace("%%", "100x100")
                }
            }
        }
    }

    IconButton {
        id: bigPlayerCloseButton
        width: Theme.itemSizeMedium
        height: width

        anchors{
            top: parent.top
            topMargin: Theme.paddingLarge
            left: parent.left
            leftMargin: Theme.paddingLarge
        }

        icon.source: "image://theme/icon-m-cancel?#FFFFFF"
        onClicked: mainPlayer.height = Theme.itemSizeLarge
    }

    IconButton {
        id: bigPlayerPlaylistButton
        width: Theme.itemSizeMedium
        height: width

        anchors{
            top: parent.top
            topMargin: Theme.paddingLarge
            right: parent.right
            rightMargin: Theme.paddingLarge
        }

        icon.source: "image://theme/icon-m-menu?#FFFFFF"
        //onClicked: pageStack.push(Qt.resolvedUrl("pages/CurrentPlaylistPage.qml"))
    }

    Image{
        id: bigPlayerTrackCover
        width: Math.min(
               bigPlayer.width - Theme.paddingLarge * 2,
               bigPlayer.height * 0.36
           )
        height: width


        anchors{
            top: bigPlayerPlaylistButton.bottom
            topMargin: Theme.paddingMedium
            horizontalCenter: parent.horizontalCenter
        }

        fillMode: Image.PreserveAspectFit
    }

    Item {
        id: bigPlayerInfoItem
        height: Theme.itemSizeMedium
        width: bigPlayer.width - Theme.paddingLarge*2

        anchors{
            top: bigPlayerTrackCover.bottom
            topMargin: Theme.paddingLarge
            left: parent.left
            leftMargin: Theme.paddingLarge
        }

        Image {
            id: bigPlayerInfoItemArtistCover
            width: parent.height
            height: width

            anchors{
                top: parent.top
                left: parent.left
            }

            fillMode: Image.PreserveAspectFit

            MouseArea{
                anchors.fill: parent
                onClicked: pageStack.push(Qt.resolvedUrl("../pages/ArtistPage.qml", { artist : track.artists[0] }))
            }
        }

        Label{
            id: bigPlayerTitleLabel
            anchors{
                left: bigPlayerInfoItemArtistCover.right
                leftMargin: Theme.paddingSmall
                bottom: parent.verticalCenter
            }
            width: parent.width - bigPlayerTrackCover.width - bigPlayerinfoButton.width - Theme.paddingSmall*2
            height: parent.height / 2
            color: Theme.highlightColor
            verticalAlignment: Text.AlignVCenter
        }

        Label{
            id: bigPlayerArtistLabel
            anchors{
                left: bigPlayerInfoItemArtistCover.right
                leftMargin: Theme.paddingSmall
                top: parent.verticalCenter
            }
            width: bigPlayerTitleLabel.width
            height: parent.height / 2
            color: Theme.primaryColor
            verticalAlignment: Text.AlignTop
        }
        Item {
            id: bigPlayerProgressArea

            width: bigPlayer.width - Theme.paddingLarge * 2
            height: Theme.itemSizeSmall

            anchors {
                top: bigPlayerInfoItem.bottom
                topMargin: Theme.paddingMedium
                horizontalCenter: parent.horizontalCenter
            }

            Rectangle {
                id: progressTrack

                width: parent.width
                height: 6
                radius: 3
                color: "#555555"

                anchors {
                    top: parent.top
                    topMargin: Theme.paddingSmall
                }

                Rectangle {
                    height: parent.height
                    radius: parent.radius
                    color: Theme.highlightColor

                    width: rootAudio.duration > 0
                        ? parent.width * Math.max(0, Math.min(1,
                            rootAudio.position / rootAudio.duration))
                        : 0
                }
            }

            MouseArea {
                width: parent.width
                height: Theme.itemSizeSmall / 2
                anchors.top: parent.top

                enabled: rootAudio.seekable && rootAudio.duration > 0

                onClicked: {
                    var ratio = Math.max(0, Math.min(1, mouseX / width))
                    rootAudio.seek(Math.round(ratio * rootAudio.duration))
                }
            }

            Label {
                anchors {
                    left: parent.left
                    top: progressTrack.bottom
                    topMargin: Theme.paddingSmall
                }

                color: "white"
                text: bigPlayer.formatTime(rootAudio.position)
            }

            Label {
                anchors {
                    right: parent.right
                    top: progressTrack.bottom
                    topMargin: Theme.paddingSmall
                }

                color: "white"
                text: bigPlayer.formatTime(rootAudio.duration)
            }
        }

        Row {
            id: bigPlayerControlsItem

            width: bigPlayer.width - Theme.paddingLarge * 2
            height: Theme.itemSizeMedium
            spacing: 0

            anchors {
                top: bigPlayerProgressArea.bottom
                topMargin: Theme.paddingMedium
                horizontalCenter: parent.horizontalCenter
            }

            // 1. Дизлайк
            Item {
                width: parent.width / 5
                height: parent.height

                IconButton {
                    width: parent.width
                    height: parent.height
                    anchors.centerIn: parent

                    icon.source: "image://theme/icon-m-like?#FFFFFF"
                    rotation: 180

                    onClicked: {
                        var track = currentPlayListModel.getCurrentTrack()

                        if (track) {
                            console.log("DISLIKE:", track.trackId)
                            user.dislike("track", track.trackId)
                        }
                    }
                }
            }

            // 2. Предыдущий трек
            Item {
                width: parent.width / 5
                height: parent.height

                IconButton {
                    width: parent.width
                    height: parent.height
                    anchors.centerIn: parent

                    enabled: currentPlayListModel.currentIndex > 0
                    icon.source: "image://theme/icon-m-previous?#FFFFFF"

                    onClicked: {
                        rootAudio.stop()
                        currentPlayListModel.currentIndex--
                    }
                }
            }

            // 3. Play / Pause
            Item {
                width: parent.width / 5
                height: parent.height

                IconButton {
                    width: parent.width
                    height: parent.height
                    anchors.centerIn: parent

                    icon.source: rootAudio.playbackState === MediaPlayer.PlayingState
                        ? "image://theme/icon-l-pause?#FFFFFF"
                        : "image://theme/icon-l-play?#FFFFFF"

                    onClicked: {
                        if (rootAudio.playbackState === MediaPlayer.PlayingState) {
                            rootAudio.pause()
                        } else {
                            rootAudio.play()
                        }
                    }
                }
            }

            // 4. Следующий трек
            Item {
                width: parent.width / 5
                height: parent.height

                IconButton {
                    width: parent.width
                    height: parent.height
                    anchors.centerIn: parent

                    enabled: currentPlayListModel.currentIndex >= 0
                             && currentPlayListModel.currentIndex
                                < currentPlayListModel.rowCount - 1

                    icon.source: "image://theme/icon-m-next?#FFFFFF"

                    onClicked: {
                        rootAudio.stop()
                        currentPlayListModel.currentIndex++
                    }
                }
            }

            // 5. Лайк
            Item {
                width: parent.width / 5
                height: parent.height

                IconButton {
                    width: parent.width
                    height: parent.height
                    anchors.centerIn: parent

                    icon.source: "image://theme/icon-m-like?#FFFFFF"

                    onClicked: {
                        var track = currentPlayListModel.getCurrentTrack()

                        if (track) {
                            console.log("LIKE:", track.trackId)
                            user.like("track", track.trackId)
                        }
                    }
                }
            }
        }
        IconButton {
            id: bigPlayerinfoButton
            width: parent.height
            height: width

            anchors{
                top: parent.top
                right: parent.right
            }

            icon.source: "image://theme/icon-m-about?#FFFFFF"
            //onClicked: pageStack.push(Qt.resolvedUrl("pages/AboutTrackPage.qml"))
        }
    }


}

