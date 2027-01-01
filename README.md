# Anti-Lag: SQM control for GL.iNet routers

A small Windows app (HTA) to switch SQM (Smart Queue Management) on and off and change its settings on GL.iNet routers over SSH.

> **Beta, unofficial.** Not affiliated with or endorsed by GL.iNet. It runs commands as `root` on your router. Use it at your own risk. The user interface is in Italian (see the table below).

## Features

- SQM status, enable and disable
- Download / upload limits and queue discipline (`cake`, `fq_codel`)
- Cake Autorate on/off
- Speed test from the PC (Cloudflare), with ping at idle and under load
- Resizable window

## Supported routers

**Firmware 4.9 or later** is required (SQM in the admin panel). **Cake Autorate** needs **4.11 or later**.

Models listed as supporting SQM in the [GL.iNet documentation](https://docs.gl-inet.com/router/en/4/interface_guide/sqm/) (checked January 2027):

| Model | Name | Tested with Anti-Lag |
|---|---|---|
| GL-MT3000 | Beryl AX | Enable/disable worked in an earlier version (repeater mode) |
| GL-BE14000 | Flint 4 | Not verified |
| GL-MT6000 | Flint 2 | No |
| GL-BE9300 | Flint 3 | No |
| GL-BE6500 | Flint 3e | No |
| GL-BE10000 | Slate 7 Pro | No |
| GL-BE3600 | Slate 7 | No |
| GL-MT3600BE | Beryl 7 | No |
| GL-MT5000 | Brume 3 | No |
| GL-E5800 | Mudi 7 | No |

**Not supported** according to the same page: Flint (AX1800), Slate AX, Slate Plus, Beryl (MT1300), Opal, Brume 2, Marble, Spitz Plus, Spitz AX, Puli AX, Mango, Mango 2, Shadow, Mudi (E750), Slate (AR750S), Puli (XE300), Spitz (X750), Convexa-B, Convexa-S, Collie, Cirrus.

A firmware 4.9+ release may not be available for every listed model yet. SQM does not work in Drop-in Gateway mode or together with QoS.

The app finds the SQM queue by itself, using the interface that carries the internet connection.

## Requirements

- Windows 10 or 11
- OpenSSH Client. In an administrator PowerShell:
  ```
  Add-WindowsCapability -Online -Name OpenSSH.Client~~~~0.0.1.0
  ```
- SQM enabled **at least once** from the router's admin panel, so the queue exists

## Installation

1. Download `AntiLag.hta`, `AntiLag.ico` and `AntiLag_collegamento.vbs` into the same folder.
2. Double-click `AntiLag_collegamento.vbs`. It asks for a **router name** and its **IP address** (the current gateway is suggested), then creates the **Anti-Lag** desktop shortcut.
3. The script asks whether to add another router. You can also run it again later. Using an existing name updates that router.
4. Open the shortcut, choose the router and press **Configura accesso**. Enter the router admin password in the console window.

The router list is stored in `%APPDATA%\antilag_routers.txt`, one `id;name;ip` per line. Delete a line to remove a router.

## Buttons

| Italian label | Meaning |
|---|---|
| ATTIVA / DISATTIVA | Enable / disable SQM |
| Aggiorna stato | Refresh status |
| Configura accesso | Set up SSH key access |
| APPLICA | Apply the settings |
| SPEED TEST | Run the speed test |
| SCUDO ATTIVO / SCUDO SPENTO | SQM is on / off |

## Choosing the limits

1. Connect the PC to the router with a cable.
2. Disable SQM and run the speed test two or three times.
3. Set the limits to about 85-90% of the typical result.
4. Enable SQM and test again. The ping under load should rise much less.

Keep Cake Autorate off on stable wired lines. It is meant for links whose bandwidth varies.

## Security

- **Configura accesso** creates an SSH key **without a passphrase** in `%USERPROFILE%\.ssh` (one per router, named `<id>_ed25519`) and adds it to the router. Anyone who can read that file has full control of the router. Do not use it on shared or work computers.
- To revoke access, remove that key from `/etc/dropbear/authorized_keys` on the router and delete the files on the PC.
- Never commit your keys to a repository.

## Notes

- The speed test can use several hundred MB per run. Do not use it on metered connections.
- Some antivirus tools flag downloaded `.hta` and `.vbs` files. Read the code before running it.
- Microsoft is phasing out VBScript, so the shortcut script may stop working on future Windows versions. You can still open `AntiLag.hta` directly.

## License

MIT
