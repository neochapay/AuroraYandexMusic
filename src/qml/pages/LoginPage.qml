/*
 * Copyright (C) 2023 Chupligin Sergey <neochapay@gmail.com>
 *
 * This library is free software; you can redistribute it and/or
 * modify it under the terms of the GNU Library General Public
 * License as published by the Free Software Foundation; either
 * version 2 of the License, or (at your option) any later version.
 *
 * This library is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
 */

import QtQuick 2.0
import Sailfish.Silica 1.0
import Nemo.Notifications 1.0
import ru.auroraos.WebView 1.0

import "../components/"

Page {
    id: loginPage

    WebView {
        id: loginView
        anchors.fill: parent

        url: "https://oauth.yandex.ru/authorize?response_type=token&client_id=23cabbbdc6cd418abb4b39c32c41195d"

        TouchInput {
            enabled: true
        }

        KeyboardInput {
            enabled: true
        }

        onUrlChanged: {
            auth.parseUrl(loginView.url.toString())
        }
    }

    Connections {
        target: auth

        onTokenChanged: {
            if (auth.token.length > 0) {
                pageContainer.replace(Qt.resolvedUrl("FeedPage.qml"))
            }
        }
    }
}
