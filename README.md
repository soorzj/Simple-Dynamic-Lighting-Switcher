<img width="1000"  alt="image" src="https://img.shields.io/badge/Simple%20Dynamic%20Lighting%20Switcher-indigo?style=plastic&logo=Lightning" />

# <img width="200"  alt="image" src="https://img.shields.io/badge/Introduction-blue" />
[Go to how to set up section](#-1)

> [!note]
> _**No Further Updates will be provided as of now**_ :
> _This Proeject is 100% complete and dont need any more updates. So this repo has been **[Archived](https://docs.github.com/en/repositories/archiving-a-github-repository/archiving-repositories)**_ 😃
> 
This .bat Script switches on/off Windows Dynamic Lighting on your devices, if you have them. The VBScript File opens the .bat file wihtout showing any command windows so its cleaner.

Windows Dynamic Lighting (`Use Dynamic Lighting on my devices`) is controlled by the `AmbientLightingEnabled` DWORD value under `HKCU\Software\Microsoft\Lighting` (`1` = On, `0` = Off). A `.bat` script can read the current value and flip it each time you run it.

A .bat file on Windows always flashes a brief console window when launched directly. To run the toggle silently with no pop-up window, keep the .bat file and launch it through a tiny VBScript wrapper (.vbs) or a scheduled task / shortcut configured to run minimized or hidden.

### 1. The Toggle Script (`start.bat`)

```bat
@echo off
setlocal

set "KEY=HKCU\Software\Microsoft\Lighting"
set "VAL=AmbientLightingEnabled"
set "CUR=1"

for /f "tokens=3" %%A in ('reg query "%KEY%" /v "%VAL%" 2^>nul ^| findstr /i "%VAL%"') do (
    set /a "CUR=%%A" 2>nul
)

if "%CUR%"=="1" (
    reg add "%KEY%" /v "%VAL%" /t REG_DWORD /d 0 /f >nul
) else (
    reg add "%KEY%" /v "%VAL%" /t REG_DWORD /d 1 /f >nul
)

endlocal

```

### 2. The Silent Launcher (`SilentStart.vbs`)

Create a second file in the **same folder** named `ToggleDynamicLightingSilent.vbs` with this content (adjust the path if you put the `.bat` file somewhere else):

```vbscript
Set WshShell = CreateObject("WScript.Shell")
WshShell.Run """C:\Scripts\ToggleDynamicLighting.bat""", 0, False
Set WshShell = Nothing

```

* The `0` argument tells Windows to hide the command prompt window completely.
* `False` lets the script launch and return immediately without blocking.

Windows lets you assign a Shortcut key directly inside a Desktop shortcut's Properties (it automatically becomes Ctrl + Alt + <key>). For it to work reliably every time, keep the shortcut on the Desktop, avoid keys already used by Windows or your apps, and expect a brief delay after signing in while Windows loads shortcuts.

# <img width="240"  alt="image" src="https://img.shields.io/badge/How%20to%20set%20up-jade" />

1. Click the green <img height="20" alt="image" src="https://img.shields.io/badge/Code%20⌵-brightgreen" /> And click on `Download Zip`
2. Extract the zip to some location like `C:\Program Files` or `D:\Scripts` [MAKE SURE YOU REMEMBER THE PATH WHERE U EXTRACTED]
3. Right Click `SilentStart.vbs` and select `Edit in Notepad` or your favourite Code Editor
4. See the Lines:
```
Set WshShell = CreateObject("WScript.Shell")
WshShell.Run """<path to start.bat>""", 0, False
Set WshShell = Nothing
```
change the `<path to start.bat>` to the path your start.bat actually lives in. For example `D:\Program Files\DynamicLighting\start.bat`.

5. Save the File
6. Click the `Toggle Dynamic Lighting` Shorcut and Change the path in it to the path of the `SilentStart.vbs` like this:
7. Click on the `Shortcut Key` Box and give your desired key combination shortcut if you need like this:
   <br>
<img  height="350" alt="image" src="https://github.com/user-attachments/assets/d9742471-8be4-42b2-a670-13b525895b81" /> <br>
7. Click `Apply` the `OK`
8. Copy the shortcut `Toggle Dynamic Lighting` and paste it on your desktop if you want the keyboard shortcut to work throughout the system.
9. You may also pin the shortcut to your taskbar for an easier approach
10. If the keyboard shortcut doesnt work, sign out and sign in again to Windows

***

# <img width="300"  alt="image" src="https://img.shields.io/badge/⚠️%20Troubleshooting-red" />

### Why Keyboard Shortcut Might Fail Sometimes (and How to Keep It Working)

* **Keep the `.lnk` (`Toggle Dynamic Lighting` shortcut) file on the Desktop:** Windows only registers shortcut keys for `.lnk` shortcuts placed directly on the Desktop (or in the Start Menu), not inside subfolders.
* **Watch for key collisions:** Avoid letters used by global hotkeys, GPU overlays, or apps (for example, `Ctrl + Alt + T`, `S`, or `Del`). If `Ctrl + Alt + L` is taken, pick another letter or `F9`–`F12`.
* **After sign-in or reboot:** Explorer indexes Desktop shortcut hotkeys shortly after sign-in, so wait 10–15 seconds after logging in before testing.


### Why The Script Might Fail Sometimes (and How to Keep It Working)

* **Make sure the paths in both `SilentStart.vbs` and the the `Toggle Dynamic Lighting.lnk` (`Toggle Dynamic Lighting` shortcut) are correct.**
* **Make sure your keybaord/mouse/pc case/ anything actuallly supports Windows Dynamic Lighting** [How to check that? See Below ⌵](#how-to-check-if--my-devices-support-windows-dynamic-lighting)

### How to check if my devices support Windows Dynamic Lighting
* Right Click on empty desktop and select `Personalisation`
* ___Windows Dynamic Lighting supported devices will show up here if you have them___:
  <img  height="500" alt="image" src="https://github.com/user-attachments/assets/2a961b2b-c4e4-4f58-920a-7b1c73247b11" />
* If you dodnt see either of these, you dont have one : )


<p align="center">
Made by : <a href="https://github.com/soorzj"><img width="80" alt="image" src="https://img.shields.io/badge/soorzj-green?style=social&logo=github" /></a>
</p>
