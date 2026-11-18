import QtQuick 2.0
import Sailfish.Silica 1.0

import ru.neochapay.ourmusic 1.0

import QtMultimedia 5.5

Item {
    id: myWave
    width: parent.width
    height: width/2

    Label{
        id: myWaveLabel
        anchors{
            horizontalCenter: parent.horizontalCenter
            bottom: myWavePlayButton.top
            bottomMargin: Theme.paddingLarge
        }
    }


    IconButton {
        id: myWavePlayButton

        width: parent.height / 3
        height: width
        anchors.centerIn: parent


        icon.source: (ourMusic.isMyWave &&
                      rootAudio.playbackState === MediaPlayer.PlayingState)
            ? "image://theme/icon-l-pause?#FFFFFF"
            : "image://theme/icon-l-play?#FFFFFF"

        onClicked: {
            if (!ourMusic.isMyWave) {
                // Первый запуск Моей волны
                ourMusic.isMyWave = true
                rotor.getStationTracks()

            } else if (rootAudio.playbackState === MediaPlayer.PlayingState) {
                // Музыка играет — ставим на паузу
                rootAudio.pause()

            } else if (rootAudio.playbackState === MediaPlayer.PausedState) {
                // Музыка на паузе — продолжаем
                rootAudio.play()

            } else {
                // Волна выбрана, но воспроизведение не запущено
                rotor.getStationTracks()
            }
        }

    }
}
