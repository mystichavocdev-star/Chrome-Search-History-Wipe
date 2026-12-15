Add-Type -AssemblyName System.Windows.Forms
Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Win32 {
    [DllImport("user32.dll")]
    public static extern bool SetForegroundWindow(IntPtr hWnd);
    [DllImport("user32.dll")]
    public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
}
"@

$chrome = Get-Process chrome -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowHandle -ne 0 } | Select-Object -First 1

if ($chrome) {
    # Bring Chrome to the front without closing anything
    [Win32]::ShowWindow($chrome.MainWindowHandle, 9) | Out-Null
    [Win32]::SetForegroundWindow($chrome.MainWindowHandle) | Out-Null
    Start-Sleep -Milliseconds 300

    # Open a new tab and go straight to Google search entries in Chrome History
    [System.Windows.Forms.SendKeys]::SendWait("^t")
    Start-Sleep -Milliseconds 250
    [System.Windows.Forms.SendKeys]::SendWait("chrome://history/?q=https://google.com{ENTER}")
    Start-Sleep -Milliseconds 1200

    # Select all search results on the History page and delete them
    [System.Windows.Forms.SendKeys]::SendWait("^a")
    Start-Sleep -Milliseconds 300
    [System.Windows.Forms.SendKeys]::SendWait("{DELETE}")
    Start-Sleep -Milliseconds 300
    [System.Windows.Forms.SendKeys]::SendWait("{ENTER}")
    Start-Sleep -Milliseconds 400

    # Close the temporary History tab
    [System.Windows.Forms.SendKeys]::SendWait("^w")
}
