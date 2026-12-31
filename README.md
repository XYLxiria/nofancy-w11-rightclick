# Windows 11 Classic Context Menu Switcher

Lightweight batch scripts (`.bat`) to restore the classic **Windows 10** right-click context menu directly in **Windows 11** without clicking *Show more options* (`Shift + F10`), along with an option to revert back to the default Windows 11 menu.

## Files Included

| File Name | Description |
| :--- | :--- |
| `Enable_Classic_Menu.bat` | Permanently enables the classic Windows 10 right-click context menu. |
| `Restore_Win11_Menu.bat` | Restores the default Windows 11 modern context menu. |

## How to Use

1. **Download or Clone** this repository to your computer:
   ```bash
   git clone https://github.com
   ```
   *(Or click **Code > Download ZIP** and extract the files).*
2. Double-click **`Enable_Classic_Menu.bat`** to run it.
3. Your screen and taskbar will briefly flicker as **Windows Explorer** automatically restarts to apply the changes.
4. Done! Press any key to close the Command Prompt window.

> **Note:** To revert to the default Windows 11 context menu at any time, simply run **`Restore_Win11_Menu.bat`** in the same way.

## How It Works

These scripts modify the registry under the current user profile (`HKEY_CURRENT_USER`), meaning **no Administrator privileges are required** and system-wide files remain untouched:

- **Enable Classic Menu:** Creates an empty entry under CLSID `{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32` to force Windows to load the legacy context menu handler.
- **Restore Windows 11 Menu:** Deletes the CLSID key so Windows falls back to its default modern XAML context menu.
- **Auto-Refresh:** Executes `taskkill /f /im explorer.exe` followed by `start explorer.exe` so changes take effect immediately without rebooting.

## Compatibility

- Windows 11 (All versions: 21H2, 22H2, 23H2, 24H2, and newer)
