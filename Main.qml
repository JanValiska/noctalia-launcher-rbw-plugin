import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons
import qs.Modules.Bar.Extras
import qs.Services.System
import qs.Services.UI
import qs.Services.UI
import qs.Widgets
import qs.Modules.MainScreen

import "Components"

Item {
    id: root

    property var pluginApi: null

    property ShellScreen screen: null

    RBWPlugin {
        id: rbwPlugin
        function register() {
            var launcherPanel = PanelService.getPanel("launcherPanel", root.screen);
            if (launcherPanel) {
                launcherPanel.registerPlugin(this);
                Logger.i("RBW", "Registered");
            } else {
                Logger.e("RBW", "No launcherPanel available.");
            }
        }
    }

    Timer {
        id: initTimer
        running: false
        repeat: false
        interval: 100
        onTriggered: {
            rbwPlugin.register();
        }
    }

    Component.onCompleted: {
        //Qt.callLater(rbwPlugin.register);
        initTimer.running = true;
    }

    IpcHandler {
        target: "rbw"

        function open() {
            rbwPlugin.open();
        }

        function lock() {
            rbwPlugin.lock();
        }

        function unlock() {
            rbwPlugin.unlock();
        }
    }
}
