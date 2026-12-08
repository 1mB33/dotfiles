#!/bin/bash

dbus-send --session --type=method_call --dest=org.kde.keyboard /Layouts org.kde.KeyboardLayouts.setLayout uint32:1
exec /home/1mb33/.local/share/waywallen-0.5.0-x86_64.AppImage --no-ui
