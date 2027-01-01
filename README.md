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

| Profile | Router | Expected SQM queue | Status |
|---|---|---|---|
| MT3000 | GL-MT3000 (Beryl AX), **in repeater mode** | `sqm.wwan` | Enable/disable worked in an earlier version. Newer features not verified. |
| FLINT 4 | GL-BE14000 (Flint 4), wired WAN | `sqm.wan` | Not verified yet. |

It needs a firmware with SQM built into the admin panel (v4.9 or later). An MT3000 using a wired WAN will probably not be recognised, because the queue has a different name.

## Requirements

- Windows 10 or 11
- OpenSSH Client. In an administrator PowerShell:
  ```
  Add-WindowsCapability -Online -Name OpenSSH.Client~~~~0.0.1.0
  ```
- SQM enabled **at least once** from the router's admin panel, so the queue exists

## Installation

1. Download `AntiLag.hta`, `AntiLag.ico` and `AntiLag_collegamento.vbs` into the same folder.
2. Double-click `AntiLag_collegamento.vbs` to create the **Anti-Lag** desktop shortcut. Run it again if you move the folder or replace the `.hta`.
3. Open the shortcut, choose your router and press **Configura accesso**. Enter the router admin password in the console window.

The default router address is `192.168.8.1`. To change it, edit `ip` in the `ROUTER` list inside `AntiLag.hta`.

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

- **Configura accesso** creates an SSH key **without a passphrase** in `%USERPROFILE%\.ssh` (`mt3000_ed25519` or `flint4_ed25519`) and adds it to the router. Anyone who can read that file has full control of the router. Do not use it on shared or work computers.
- To revoke access, remove that key from `/etc/dropbear/authorized_keys` on the router and delete the files on the PC.
- Never commit your keys to a repository.

## Notes

- The speed test can use several hundred MB per run. Do not use it on metered connections.
- Some antivirus tools flag downloaded `.hta` and `.vbs` files. Read the code before running it.
- Microsoft is phasing out VBScript, so the shortcut script may stop working on future Windows versions. You can still open `AntiLag.hta` directly.

## License

MIT
