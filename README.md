# Update-All-Apps.bat

A small Windows 11 batch utility that kicks off system and app updates in one go:

1. Triggers Windows Update (scan, download, and install).
2. Updates apps installed via **winget**.
3. Refreshes Microsoft Store apps by resetting the Store cache.

Designed for personal use on Windows 11.

---

## File

- **Script name:** `Update-All-Apps.bat`
- **Version:** 1.6 (Updated Win11)
- **Author:** Bob Paydar

---

## What this script does

### 1. Trigger Windows Update

The script uses the `UsoClient` commands to ask Windows Update to:

- Start a scan for updates
- Download available updates
- Begin installation of updates

Commands used:

```bat
UsoClient StartScan
UsoClient StartDownload
UsoClient StartInstall
```

These commands are not guaranteed to produce visible output, but they typically nudge the Windows Update service to run.

> Note: Some updates (especially feature updates or driver/firmware updates) may still require a manual restart or additional user interaction.

---

### 2. Update apps via winget

If `winget` is available on the system and in the `PATH`, the script:

1. Lists available upgrades:
   ```bat
   winget upgrade
   ```
2. Installs all available upgrades:
   ```bat
   winget upgrade --all --include-unknown --accept-source-agreements --accept-package-agreements
   ```

Flags used:

- `--all` – upgrade all packages with available updates.
- `--include-unknown` – include packages where version information is limited.
- `--accept-source-agreements` / `--accept-package-agreements` – auto-accept license terms to avoid prompts.

If `winget` is **not** installed or not in the `PATH`, the script skips this step and prints a message:

```text
winget is NOT installed or not in PATH.
Skipping winget app updates.
```

---

### 3. Refresh Microsoft Store apps

Finally, the script resets the Microsoft Store cache using:

```bat
wsreset.exe
```

This can help nudge app updates from the Microsoft Store and can sometimes fix Store-related issues.

---

## Requirements

- **Operating System:** Windows 11 (also works on most modern Windows 10 builds, but intended for Win11).
- **Privileges:** Must be run as **Administrator**.
- **Optional, but recommended:**
  - `winget` installed and available in the system `PATH`.

The script checks for admin rights by trying to access a protected system path:

```bat
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if not "%errorlevel%"=="0" (
    echo This script must be run as Administrator.
    ...
)
```

If not elevated, it exits and prints instructions to run it as admin.

---

## How to use

1. Save the script as `Update-All-Apps.bat` somewhere on your system (e.g., Desktop or a utilities folder).
2. **Right-click** `Update-All-Apps.bat` and choose:
   - **"Run as administrator"**
3. A Command Prompt window will appear and walk through:
   - `[1/3]` Triggering Windows Update
   - `[2/3]` Updating apps via `winget` (if available)
   - `[3/3]` Refreshing Microsoft Store apps
4. Wait for the script to finish. At the end you will see:

   ```text
   Update script finished.
   - Windows Update was triggered.
   - winget apps were updated (if winget is available).
   - Microsoft Store cache was reset.
   Some updates may complete only after a reboot.
   Press any key to Exit.
   ```

5. Press any key to close the window.
6. If requested by Windows or apps, **restart your PC** to complete updates.

---

## Typical use cases

- Preparing a machine before important work or deployment.
- Regular maintenance to keep Windows, Store apps, and `winget`-managed apps updated.
- Quick one-liner for users who prefer a single script instead of multiple manual steps.

---

## Troubleshooting

- **Script says it must be run as Administrator**
  - Right-click the `.bat` file and select **"Run as administrator"**.
  - If using a shortcut, edit the shortcut properties and enable **"Run as administrator"**.

- **winget is not found**
  - Make sure you have the **App Installer** from the Microsoft Store installed.
  - Confirm `winget` works by running `winget --version` in a normal Command Prompt.

- **Updates don’t seem to run**
  - `UsoClient` commands are best-effort triggers, not guaranteed.
  - Open **Settings → Windows Update** to confirm that updates are pending or installing.
  - Some updates might require multiple restarts or additional time.

- **Store reset window closes quickly**
  - `wsreset.exe` briefly opens a blank window, clears the cache, and then relaunches the Microsoft Store. This is expected behavior.

---

## Safety and notes

- The script does **not** forcibly reboot your system.
- It does **not** uninstall anything; it only requests updates/refresh operations.
- Long-running updates (especially via `winget`) may take time depending on your internet connection and number of installed apps.

---

## Changelog

- **v1.6 (Updated Win11)**
  - Current version reflected in the script banner.
  - Polished update flow for Windows 11 and `winget`.

---

## Credits

- **Programmer:** Bob Paydar
- **Script:** `Update-All-Apps.bat`

Use, customize, or extend this script as needed for your own Windows maintenance toolkit.
