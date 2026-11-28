# UXTapFix

Improve missing UX on your MacBook. This was never finished feature and always overlooked. A three-finger trackpad tap that closes tabs, opens links, quits Dock apps, closes windows in Mission Control, and deletes Calendar events.

<p align="center">
  <video src="https://raw.githubusercontent.com/janmichek/UXTapFix/main/assets/previews/demo.mp4" width="720" controls muted playsinline alt="UXTapFix demo: a three-finger tap closes a tab, closes Mission Control windows, deletes Calendar events, quits Dock apps, and pastes in Terminal"></video>
</p>


## Features

This is what you can do with a 3-finger tap or a middle click:

- Close tab
- Open links in a new tab
- Close the window in Mission Control
- Delete the Calendar event
- Quit an app from the Dock
- Force quit an app from the Dock
- Paste text in Terminal

## Install

Download the installer from latest [release](https://github.com/janmichek/UXTapFix/releases/). Continue with helpful installer setup.

Setup installs a small background service in your user folder and helps you grant the permissions macOS requires. Requires **macOS 13** or later.

**Possible conflicts:** if macOS opens Look Up on a three-finger tap, set **System Settings → Trackpad → Point & Click → Look up & data detectors** to *Force Click with one finger*.

## Permissions

**Accessibility** is required so UXTapFix can see the Dock icon, Mission Control window, or Calendar event under the pointer. Enable it in System Settings; Setup restarts the service automatically.
