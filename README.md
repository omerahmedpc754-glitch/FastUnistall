# Fast Uninstall

Uninstall apps on Zorin OS without typing commands. Open Fast Uninstall from the app menu, pick an app, choose how clean you want it, and enter your password. Done.

## How it works

1. Open Fast Uninstall from the app menu (press the Super key and search for it).
2. Pick an app from the list. Start typing to search.
3. Choose how to remove it:
   - Just the app: removes the app and keeps your settings and data, in case you reinstall it later.
   - Deep clean: removes the app and all its files, including settings and data. This cannot be undone, so you are asked to confirm.
4. Enter your password in the terminal that opens.
5. A window tells you the app was removed.

Before anything is removed, Fast Uninstall checks what else would go with the app. If other packages would be removed too, it warns you and lists them. Core system packages are never shown in the list.

## Install

1. Download this project from GitHub (green Code button, then Download ZIP) and extract it.
2. Right-click setup.sh, open Properties, go to Permissions, and tick Allow executing file as program.
3. Double-click setup.sh and choose Run in Terminal. Enter your password if it asks.
4. When it says Done, open the app menu and search for Fast Uninstall.

Prefer the terminal? Open one in the project folder and run: chmod +x setup.sh && ./setup.sh

## Good to know

- Works on apps installed from packages, such as .deb files and apps from the software store.
- Flatpak and Snap apps are not listed yet.
- Deep clean removes the app's settings in your home folder. Back up anything you want to keep first.
- Tested on Zorin OS. Other Ubuntu-based systems should work too, but are not tested.

Made by the same person as OS Fast Downloads, which installs files with one right-click.

Notes
• This is untested. It reads the package list with dpkg and apt, so if the list comes up empty or an app is missing, tell me what you see and I will adjust it.
• Just the app uses apt remove, so settings are kept. Deep clean uses apt purge, then autoremove, then deletes the app's folders in your home directory. It looks for folders named after the package, so some apps with differently named folders may leave a few small files behind.
• If setup.sh says permission denied, run chmod +x setup.sh first.
