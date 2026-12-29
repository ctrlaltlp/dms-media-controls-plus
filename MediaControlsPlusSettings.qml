import QtQuick
import qs.Common
import qs.Widgets
import qs.DCommon.Widgets
import qs.Modules.Plugins

PluginSettings {
    id: root
    pluginId: "mediaControlsPlus"
    property bool volumeScrollReadDescFlash: false
    property bool middleClickMuteReadDescFlash: false
    property bool showMediaControlsRequiredFlash: false

    Timer {
        id: volumeScrollReadDescTimer
        interval: 2000
        repeat: false
        onTriggered: root.volumeScrollReadDescFlash = false
    }

    Timer {
        id: middleClickMuteReadDescTimer
        interval: 2000
        repeat: false
        onTriggered: root.middleClickMuteReadDescFlash = false
    }

    Timer {
        id: showMediaControlsRequiredTimer
        interval: 2000
        repeat: false
        onTriggered: root.showMediaControlsRequiredFlash = false
    }

    Item {
        width: parent.width
        height: Math.max(settingsTitle.implicitHeight, defaultsButtonsRow.implicitHeight)

        StyledText {
            id: settingsTitle
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            text: "Settings"
            font.pixelSize: Theme.fontSizeLarge
            font.weight: Font.Bold
            color: Theme.surfaceText
        }

        Row {
            id: defaultsButtonsRow
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            spacing: Theme.spacingS

            DankButton {
                text: "Niri Defaults"
                iconName: "restart_alt"
                onClicked: {
                    // Apply in dependency-safe order so resulting state is deterministic.
                    fullOverlayToggle.value = false
                    volumeScrollToggle.value = false
                    excludeWorkspaceAreaScrollToggle.value = true
                    widgetOnlyVolumeScrollToggle.value = true
                    middleClickMuteToggle.value = true
                    widgetMiddleClickNextSongToggle.value = false
                    showMediaControlsToggle.value = true
                    excludedSitesSetting.value = excludedSitesSetting.defaultValue
                    excludedAppsSetting.value = excludedAppsSetting.defaultValue
                    textSeekbarToggle.value = false
                    seekbarVisualFeedbackToggle.value = true
                    widgetAreaScrollSeekToggle.value = false
                    widgetScrollSeekStepSetting.value = widgetScrollSeekStepSetting.defaultValue
                    rightClickMediaTabToggle.value = true
                    widgetClickOpensPlayerToggle.value = false
                    volumeScrollStepSetting.value = volumeScrollStepSetting.defaultValue
                    scrollVolumeSoundFeedbackToggle.value = false
                    showOsdAtLimitsToggle.value = true
                }
            }

            DankButton {
                text: "Hypr Defaults"
                iconName: "restart_alt"
                onClicked: {
                    // Apply in dependency-safe order so resulting state is deterministic.
                    fullOverlayToggle.value = true
                    volumeScrollToggle.value = true
                    excludeWorkspaceAreaScrollToggle.value = true
                    widgetOnlyVolumeScrollToggle.value = false
                    middleClickMuteToggle.value = true
                    widgetMiddleClickNextSongToggle.value = false
                    showMediaControlsToggle.value = true
                    excludedSitesSetting.value = excludedSitesSetting.defaultValue
                    excludedAppsSetting.value = excludedAppsSetting.defaultValue
                    textSeekbarToggle.value = false
                    seekbarVisualFeedbackToggle.value = true
                    widgetAreaScrollSeekToggle.value = false
                    widgetScrollSeekStepSetting.value = widgetScrollSeekStepSetting.defaultValue
                    rightClickMediaTabToggle.value = true
                    widgetClickOpensPlayerToggle.value = false
                    volumeScrollStepSetting.value = volumeScrollStepSetting.defaultValue
                    scrollVolumeSoundFeedbackToggle.value = false
                    showOsdAtLimitsToggle.value = true
                }
            }
        }
    }

    Rectangle {
        width: parent.width
        height: 1
        color: Theme.outline
        opacity: 0.3
    }

    ToggleSetting {
        id: fullOverlayToggle
        settingKey: "fullOverlay"
        label: "Full Bar Overlay"
        description: "Captures scroll and/or middle-clicks across the entire bar area to change volume and/or mute when enabled. It will disable any mouse scroll and middle-click events you may have on the bar such as workspace scroll."
        defaultValue: true
        onValueChanged: {
            if (value && !volumeScrollToggle.value)
                volumeScrollToggle.value = true
            if (!value && volumeScrollToggle.value)
                volumeScrollToggle.value = false
            if (!value && !showMediaControlsToggle.value && middleClickMuteToggle.value)
                middleClickMuteToggle.value = false
        }
    }

    ToggleSetting {
        id: volumeScrollToggle
        settingKey: "volumeScroll"
        label: root.volumeScrollReadDescFlash ? "Volume Scroll (Requires Full Bar Overlay)" : "Volume Scroll"
        description: "Use mouse wheel to change volume on the bar. Requires Full Bar Overlay enabled."
        defaultValue: true
        onValueChanged: {
            if (value && !fullOverlayToggle.value) {
                root.volumeScrollReadDescFlash = true
                volumeScrollReadDescTimer.restart()
                value = false
            }
        }
    }

    ToggleSetting {
        id: excludeWorkspaceAreaScrollToggle
        settingKey: "excludeWorkspaceAreaScroll"
        label: "Exclude Workspace Area From Scroll"
        description: "Leave wheel input over the workspace switcher on the bar alone so it switches workspaces instead of changing volume. Requires Full Bar Overlay and Volume Scroll."
        defaultValue: true
        enabled: fullOverlayToggle.value && volumeScrollToggle.value
    }

    ToggleSetting {
        id: showMediaControlsToggle
        settingKey: "showMediaControls"
        label: root.showMediaControlsRequiredFlash ? "Show Media Controls (Required)" : "Show Media Controls"
        description: "Show media controls widget."
        defaultValue: true
        onValueChanged: {
            if (!value) {
                widgetOnlyVolumeScrollToggle.value = false
                widgetMiddleClickNextSongToggle.value = false
                seekbarVisualFeedbackToggle.value = false
                textSeekbarToggle.value = false
                widgetAreaScrollSeekToggle.value = false
                rightClickMediaTabToggle.value = false
                if (!fullOverlayToggle.value && middleClickMuteToggle.value)
                    middleClickMuteToggle.value = false
            }
        }
    }

    ToggleSetting {
        id: widgetOnlyVolumeScrollToggle
        settingKey: "widgetOnlyVolumeScroll"
        label: "Widget Volume Control"
        description: "Use mouse wheel and middle-click on the entire Media Controls widget area to change volume and mute. Works without Full Bar Overlay."
        defaultValue: false
        onValueChanged: {
            if (value && !showMediaControlsToggle.value) {
                root.showMediaControlsRequiredFlash = true
                showMediaControlsRequiredTimer.restart()
                value = false
            }
        }
    }

    ToggleSetting {
        id: widgetMiddleClickNextSongToggle
        settingKey: "widgetMiddleClickNextSong"
        label: "Widget Middle Click Next Song"
        description: "Use middle-click on widget area for next song."
        defaultValue: false
        onValueChanged: {
            if (value && !showMediaControlsToggle.value) {
                root.showMediaControlsRequiredFlash = true
                showMediaControlsRequiredTimer.restart()
                value = false
                return
            }
            if (value && middleClickMuteToggle.value)
                middleClickMuteToggle.value = false
        }
    }

    StringSetting {
        id: volumeScrollStepSetting
        settingKey: "step"
        label: "Scroll Step"
        description: "Volume change per scroll tick for both Volume Scroll and Widget Volume Control (default: 5)"
        placeholder: "5"
        defaultValue: "5"
        enabled: (fullOverlayToggle.value && volumeScrollToggle.value) || widgetOnlyVolumeScrollToggle.value
    }

    ToggleSetting {
        id: middleClickMuteToggle
        settingKey: "middleClickMute"
        label: root.middleClickMuteReadDescFlash ? "Middle Click Mute (Read Description)" : "Middle Click Mute"
        description: "Middle-click to mute audio. Requires Full Bar Overlay or Widget Volume Control."
        defaultValue: true
        onValueChanged: {
            if (value && !fullOverlayToggle.value && !widgetOnlyVolumeScrollToggle.value) {
                root.middleClickMuteReadDescFlash = true
                middleClickMuteReadDescTimer.restart()
                value = false
                return
            }
            if (value && widgetMiddleClickNextSongToggle.value)
                widgetMiddleClickNextSongToggle.value = false
        }
    }

    Rectangle {
        width: parent.width
        height: 1
        color: Theme.outline
        opacity: 0.3
    }

    ToggleSetting {
        id: rightClickMediaTabToggle
        settingKey: "rightClickOpensMediaTab"
        label: "Right Click Opens Media Tab"
        description: "When enabled, right-click on the widget/title area opens media controls popout content."
        defaultValue: false
        enabled: showMediaControlsToggle.value
    }

    ToggleSetting {
        id: widgetClickOpensPlayerToggle
        settingKey: "widgetClickOpensPlayer"
        label: "Click Widget Opens Player"
        description: "When enabled, left-clicking the widget area outside the playback controls opens the current media player. Mutually exclusive with Widget Seekbar."
        defaultValue: false
        enabled: showMediaControlsToggle.value
        onValueChanged: {
            if (value && textSeekbarToggle.value)
                textSeekbarToggle.value = false
        }
    }

    ToggleSetting {
        id: seekbarVisualFeedbackToggle
        settingKey: "seekbarVisualFeedback"
        label: "Seekbar Visual Feedback"
        description: "Show seekbar progress under the title area. Unreliable on Firefox/browser MPRIS; may show wrong position until manually seeking."
        defaultValue: false
        enabled: showMediaControlsToggle.value
    }

    ToggleSetting {
        id: textSeekbarToggle
        settingKey: "textSeekbarEnabled"
        label: "Widget Seekbar"
        description: "Enable a seekbar on the widget title area - can drag or click to seek on song title area. Mutually exclusive with Click Widget Opens Player."
        defaultValue: false
        enabled: showMediaControlsToggle.value
        onValueChanged: {
            if (value && widgetClickOpensPlayerToggle.value)
                widgetClickOpensPlayerToggle.value = false
        }
    }

    ToggleSetting {
        id: widgetAreaScrollSeekToggle
        settingKey: "widgetAreaScrollSeek"
        label: "Widget Scroll To Seek"
        description: "Use mouse wheel on Media Controls to seek the current song."
        defaultValue: false
        enabled: showMediaControlsToggle.value
    }

    StringSetting {
        id: widgetScrollSeekStepSetting
        settingKey: "widgetScrollSeekStep"
        label: "Scroll To Seek Step"
        description: "Seek seconds per wheel notch for Widget Scroll To Seek (default: 10)."
        placeholder: "10"
        defaultValue: "10"
        enabled: showMediaControlsToggle.value && widgetAreaScrollSeekToggle.value
    }

    Rectangle {
        width: parent.width
        height: 1
        color: Theme.outline
        opacity: 0.3
    }

    ToggleSetting {
        id: scrollVolumeSoundFeedbackToggle
        settingKey: "scrollVolumeSoundFeedback"
        label: "Scroll Volume Sound Feedback"
        description: "Play volume change sound while scrolling volume. Applied only when no active media player is playing."
        defaultValue: false
    }

    ToggleSetting {
        id: showOsdAtLimitsToggle
        settingKey: "showOsdAtLimits"
        label: "Show Volume OSD At Limits"
        description: "Show volume OSD when scrolling down at 0% or scrolling up at max volume."
        defaultValue: true
    }

    component ExcludedSetting: Column {
        id: settingRoot
        property var settingsRoot: null
        property string settingKey: ""
        property string label: ""
        property string description: ""
        property string placeholder: ""
        property string defaultValue: ""
        property string value: defaultValue
        property bool isInitialized: false
        property bool _loading: false

        width: parent ? parent.width : 0
        spacing: Theme.spacingS

        function loadValue() {
            if (!settingsRoot || !settingsRoot.pluginService)
                return;
            const loaded = String(settingsRoot.loadValue(settingKey, defaultValue));
            if (textField.activeFocus && isInitialized)
                return;
            _loading = true;
            value = loaded;
            textField.text = loaded;
            _loading = false;
            isInitialized = true;
        }

        Component.onCompleted: Qt.callLater(loadValue)

        function commit() {
            if (!isInitialized)
                return;
            if (textField.text === value)
                return;
            value = textField.text;
        }

        onValueChanged: {
            if (textField && textField.text !== value)
                textField.text = value;
            if (!_loading && isInitialized)
                settingsRoot.saveValue(settingKey, value);
        }

        StyledText {
            text: settingRoot.label
            font.pixelSize: Theme.fontSizeLarge
            font.weight: Theme.fontWeightMedium
            color: Theme.surfaceText
        }

        StyledText {
            text: settingRoot.description
            font.pixelSize: Theme.fontSizeSmall
            color: Theme.surfaceVariantText
            width: parent.width
            wrapMode: Text.WordWrap
        }

        DTextField {
            id: textField
            width: parent.width
            font.pixelSize: Theme.fontSizeLarge
            placeholderText: settingRoot.placeholder
            onEditingFinished: settingRoot.commit()
            onActiveFocusChanged: {
                if (!activeFocus)
                    settingRoot.commit();
            }
        }
    }

    ExcludedSetting {
        id: excludedSitesSetting
        settingsRoot: root
        settingKey: "excludedSites"
        label: "Excluded Sites"
        description: "Comma-separated sites or keywords to ignore from MPRIS metadata (title, URL, artist, or album). Default: reddit, redd.it"
        placeholder: "reddit, redd.it, youtube, twitch.tv"
        defaultValue: "reddit, redd.it"
        enabled: showMediaControlsToggle.value
    }

    ExcludedSetting {
        id: excludedAppsSetting
        settingsRoot: root
        settingKey: "excludedApps"
        label: "Excluded Apps"
        description: "Comma-separated player identities, desktop entries, or D-Bus names to ignore (for example discord, spotify). Default: discord"
        placeholder: "discord, spotify"
        defaultValue: "discord"
        enabled: showMediaControlsToggle.value
    }
}
