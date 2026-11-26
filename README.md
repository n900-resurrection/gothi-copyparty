# gothi-copyparty

A module for [gothi](https://github.com/n900-resurrection/n900-gothi): the entry **File server** in the menu **Modules** shows whether the file server ([copyparty](https://github.com/n900-resurrection/nokia-n900-apps/tree/master/apps/copyparty)) runs, **OK** starts or stops it, and while it runs the screen shows the address for the browser of your computer and the **users and passwords** of the server (the accounts of `~/.copyparty/share.conf`); **Up/Down** scroll the list.

| menu Modules | off | starting | on |
|---|---|---|---|
| ![Modules](screenshots/modules-menu.png) | ![Off](screenshots/off.png) | ![Starting](screenshots/starting.png) | ![On](screenshots/on.png) |

*(Screenshots are rendered on a computer with the same code, a made-up address and commands that only simulate the server.)*

The server needs about 17 seconds after the start before it answers, so the screen says *starting* until it does (`ready` in the manifest) and only then shows ON and the address.

It has no code: `module.json` only names the commands of `copyparty-share` (status, start, stop, url, the accounts, a check that the port answers) and a deed for the dolphin (2 XP for a toggle). Install it next to `gothi` and `copyparty`, restart gothi. How modules work: README of gothi, "Modules".
