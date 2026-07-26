#!/usr/bin/env bash
# Launcher for Suno Studio Suite QML GUI
cd "$(dirname "$0")"
export QT_QUICK_CONTROLS_STYLE=Basic
qml -I qml qml/main.qml
