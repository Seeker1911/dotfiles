#!/usr/bin/env python3
import json
import plistlib
import re
from pathlib import Path

SETTINGS = Path.home() / ".config/vorssaint/settings.plist"

ROLES = {
    "keepAwakeShortcut": (["hotkeyEnabled"], "keepAwake"),
    "shelfShortcut": (["shelfEnabled", "shelfShortcutEnabled"], "shelf"),
    "switcherShortcut": (["switcherEnabled"], "switcher"),
    "switcherWindowShortcut": (["switcherEnabled"], "switcher"),
    "switcherAllWindowsShortcut": (["switcherEnabled", "switcherAllWindowsShortcutEnabled"], "switcher"),
    "clipboardHistoryShortcut": (["clipboardHistoryEnabled", "clipboardHistoryShortcutEnabled"], "clipboardHistory"),
    "soundOutputSwitcherShortcut": (["soundOutputSwitcherEnabled"], "soundOutputSwitcher"),
    "pastePlainShortcut": (["pastePlainEnabled"], "pastePlain"),
    "finderRenameShortcut": (["finderRenameEnabled"], "finderRename"),
    "colorPickerShortcut": (["colorPickerShortcutEnabled"], "colorPicker"),
    "screenOCRShortcut": (["screenOCRShortcutEnabled"], "screenOCR"),
    "screenQRShortcut": (["screenQRShortcutEnabled"], "screenOCR"),
    "micMuteShortcut": (["micMuteShortcutEnabled"], "micMute"),
    "quitAppsShortcut": (["quitAppsShortcutEnabled"], "quitApps"),
    "quitAppsExceptFrontShortcut": (["quitAppsExceptFrontShortcutEnabled"], "quitApps"),
    "quickLauncherShortcut": (["quickLauncherShortcutEnabled"], "quickLauncher"),
    "screenshotShortcut": (["screenshotShortcutEnabled"], "screenshot"),
    "screenshotScrollingShortcut": (["screenshotScrollingShortcutEnabled"], "screenshot"),
    "screenshotFullScreenShortcut": (["screenshotFullScreenShortcutEnabled"], "screenshot"),
    "screenshotLastCaptureShortcut": (["screenshotLastCaptureShortcutEnabled"], "screenshot"),
    "screenshotUploadShortcut": (["screenshotUploadShortcutEnabled", "screenshotSharingEnabled"], "screenshot"),
    "recentCapturesShortcut": (["recentCapturesShortcutEnabled"], "screenshot"),
    "screenshotClipboardShortcut": (["screenshotClipboardShortcutEnabled"], "screenshot"),
    "cameraPreviewShortcut": (["cameraPreviewShortcutEnabled"], "cameraPreview"),
    "scratchpadShortcut": (["scratchpadShortcutEnabled"], "scratchpad"),
    "snippetLibraryShortcut": (["snippetLibraryEnabled"], "textSnippets"),
    "commandBarShortcut": (["commandBarShortcutEnabled"], "commandBar"),
    "commandBarEmojiShortcut": (["commandBarEmojiShortcutEnabled"], "commandBar"),
    "recorderShortcut": (["recorderShortcutEnabled"], "screenRecorder"),
    "displayBrightnessDecreaseShortcut": (["brightnessControlEnabled", "displayBrightnessShortcutsEnabled"], "brightness"),
    "displayBrightnessIncreaseShortcut": (["brightnessControlEnabled", "displayBrightnessShortcutsEnabled"], "brightness"),
    "keyboardBrightnessDecreaseShortcut": (["keyboardBrightnessShortcutsEnabled"], "brightness"),
    "keyboardBrightnessIncreaseShortcut": (["keyboardBrightnessShortcutsEnabled"], "brightness"),
    "pointerDisplayShortcut": (["pointerDisplayEnabled"], "windowLayout"),
    "notchShortcut": (["notchEnabled", "notchShortcutEnabled"], "notch"),
    "windowDirectionalShortcut": (["windowDirectionalEnabled"], "windowLayout"),
}

KEYS = {
    0: "A", 1: "S", 2: "D", 3: "F", 4: "H", 5: "G", 6: "Z", 7: "X", 8: "C", 9: "V",
    11: "B", 12: "Q", 13: "W", 14: "E", 15: "R", 16: "Y", 17: "T", 18: "1", 19: "2",
    20: "3", 21: "4", 22: "6", 23: "5", 24: "=", 25: "9", 26: "7", 27: "-", 28: "8",
    29: "0", 30: "]", 31: "O", 32: "U", 33: "[", 34: "I", 35: "P", 36: "Return", 37: "L",
    38: "J", 39: "'", 40: "K", 41: ";", 42: "\\", 43: ",", 44: "/", 45: "N", 46: "M",
    47: ".", 48: "Tab", 49: "Space", 50: "`", 51: "⌫", 53: "Esc",
    96: "F5", 97: "F6", 98: "F7", 99: "F3", 100: "F8", 101: "F9", 103: "F11", 109: "F10",
    111: "F12", 115: "Home", 116: "PgUp", 117: "⌦", 118: "F4", 119: "End", 120: "F2",
    121: "PgDn", 122: "F1", 123: "←", 124: "→", 125: "↓", 126: "↑",
}

MODIFIERS = {"control": "⌃", "option": "⌥", "shift": "⇧", "command": "⌘"}


def pretty(shortcut):
    mods, code = shortcut.split(":")
    symbols = [MODIFIERS[m] for m in mods.split("+") if m]
    return " ".join(symbols + [KEYS.get(int(code), f"key{code}")])


def label(key):
    return re.sub(r"(?<=[a-z])(?=[A-Z])", " ", key.removesuffix("Shortcut")).lower()


def active(settings):
    installed = lambda feature: settings.get(f"featureAvailable.{feature}", False)
    roles = [
        (key, settings[key], feature)
        for key, (switches, feature) in ROLES.items()
        if installed(feature) and all(settings.get(s, False) for s in switches)
    ]
    layouts = [
        (key.removeprefix("windowLayoutShortcut"), value, "windowLayout")
        for key, value in settings.items()
        if key.startswith("windowLayoutShortcut") and isinstance(value, str)
    ] if installed("windowLayout") and settings.get("windowLayoutShortcutsEnabled") else []
    radial = [
        (f"radialMenu {p['name'] or p['preset']}", p["shortcut"], "radialMenu")
        for p in json.loads(settings["radialMenuProfiles"])
    ] if installed("radialMenu") and settings.get("radialMenuEnabled") else []
    return [(label(k), v, f) for k, v, f in roles + layouts + radial if v and v != "none"]


settings = plistlib.loads(SETTINGS.read_bytes())["settings"]
for name, shortcut, feature in sorted(active(settings), key=lambda r: (r[2], r[0])):
    print(f"{pretty(shortcut):<16} {feature:<18} {name}")
