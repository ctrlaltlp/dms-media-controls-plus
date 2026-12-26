import QtQuick
import qs.Widgets

MediaArtwork {
    id: root

    property var activePlayer: null
    property bool showAnimation: true

    artUrl: activePlayer?.trackArtUrl ?? ""
}
