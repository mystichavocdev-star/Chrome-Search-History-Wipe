# Setup Instructions

Follow these steps to set up the **`Ctrl + Alt + 9`** Chrome search history shortcut on Windows.

## 1. Download the Folder
1. Click the green **`<> Code`** button at the top of this repository and select **Download ZIP**.
2. Extract the ZIP file and move the **`ChromeSearchHistoryWipe`** folder to a permanent location on your PC (for example, `Documents\ChromeSearchHistoryWipe`).
3. Keep `wipe-history.ps1` and `run-wipe.bat` together inside that same folder.

## 2. Create a Desktop Shortcut
1. Open the **`ChromeSearchHistoryWipe`** folder.
2. Right-click **`run-wipe.bat`** and select **Send to > Desktop (create shortcut)** *(on Windows 11, click **Show more options** first)*.

## 3. Bind the Keybind (`Ctrl + Alt + 9`)
1. Go to your **Desktop**, right-click the new **`run-wipe.bat - Shortcut`**, and click **Properties**.
2. Click inside the **Shortcut key** box and press **`9`** (Windows automatically sets it to **`Ctrl + Alt + 9`**).
3. Change the **Run** dropdown from *Normal window* to **Minimized** so the command window stays hidden.
4. Click **OK**.

## 4. Usage & Notes
- **Triggering the Wipe:** Whenever Google Chrome is open, press **`Ctrl + Alt + 9`** to clear your Google search history without closing your tabs.
- **Keep the Desktop Shortcut:** Windows only listens for custom shortcut keys on `.lnk` files located on your **Desktop** or in the **Start Menu** (you can rename the shortcut, just don't move it out of your Desktop folder).
- **Google Account Activity:** If you are signed into a Google Account with Web & App Activity turned on, cloud search history is stored separately at [https://google.com](https://google.com).
