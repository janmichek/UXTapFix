# UXTapFix

Improve missing UX on your MacBook. This was never finished feature and always overlooked. A three-finger trackpad tap that closes tabs, opens links, quits Dock apps, closes windows in Mission Control, and deletes Calendar events.

<p align="center">
  <video src="https://github.com/user-attachments/assets/62467f55-40fb-4930-80f8-d18f23e503db" width="720" controls muted playsinline alt="UXTapFix demo: a three-finger tap closes tabs, closes Mission Control windows, deletes Calendar events, quits Dock apps, and pastes in Terminal"></video>
</p>

<p align="center">
  <a href="https://github.com/janmichek/UXTapFix/raw/main/assets/previews/demo.mp4">Download the MP4 version</a>
</p>


## Featured

This is what you can do with a 3-finger tap or a middle click:

- Close tabs with a 3-finger tap / middle click.
- Open links in a new tab with a 3-finger tap / middle click.
- Close the window under the pointer in Mission Control or App Exposé with a 3-finger tap / middle click.
- Delete the Calendar event under the pointer with a 3-finger tap / middle click.
- Quit an app from the Dock with a 3-finger tap / middle click.
- Force quit an app from the Dock with 3x 3-finger tap / middle click.
- Paste text in Terminal with a 3-finger tap.

Calendar deletion takes effect immediately. macOS still asks before removing a recurring event.

## Install

Download the installer from latest [release](https://github.com/janmichek/UXTapFix/releases/). Continue with helpful installer setup.

Setup installs a small background service in your user folder and helps you grant the permissions macOS requires. Requires **macOS 13** or later.

**Possible conflicts:** if macOS opens Look Up on a three-finger tap, set **System Settings → Trackpad → Point & Click → Look up & data detectors** to *Force Click with one finger*.

## Permissions

**Accessibility** is required so UXTapFix can see the Dock icon, Mission Control window, or Calendar event under the pointer. Enable it in System Settings; Setup restarts the service automatically.
