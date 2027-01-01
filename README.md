# UXTapFix

Enhance 3-finger tap and middle-click controls with new functions. A three-finger trackpad tap that closes tabs, opens links, quits Dock apps, and more. The 3-finger tap is a nice concept but a finished implementation that has always been overlooked. 
f
And it was never equal to the middle-button mouse click, which hosted more features. In addition, this app will make those controls equal.

Watch what it can do:

https://github.com/user-attachments/assets/3ad60b0d-5251-4a6d-8e01-ab5589960d6b


## Features

This is what you can do with a 3-finger tap / a middle click:

- Close tab
- Open links in a new tab
- Close the window in Mission Control
- Delete the Calendar event
- Quit an app from the Dock
- Force quit an app from the Dock
- Paste text in Terminal

## Install

Download the installer from the latest [release](https://github.com/janmichek/UXTapFix/releases/). Continue with helpful installer setup.

Setup installs a small background service in your user folder and helps you grant the permissions macOS requires. Requires **macOS 13** or later.

**Possible conflicts:** If macOS opens Look Up on a three-finger tap, set **System Settings → Trackpad → Point & Click → Look up & data detectors** to *Force Click with one finger*.

## Permissions

**Accessibility** is required so UXTapFix can see the Dock icon, Mission Control window, or Calendar event under the pointer. Enable it in System Settings; Setup restarts the service automatically.
