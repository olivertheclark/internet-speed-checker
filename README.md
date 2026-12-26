# Windows Internet Speed & Ping Logger

A lightweight PowerShell script that automatically runs scheduled internet speed tests using the official [Ookla Speedtest CLI](https://speedtest.net) and logs your results to a clean, spreadsheet-ready `.csv` file.

Works with any internet provider (Starlink, fiber, cable, cellular, or VPN) on Windows 10 and Windows 11.

## Features
- **Automated Logging:** Continuously records Timestamp, Ping (ms), Jitter (ms), Download (Mbps), Upload (Mbps), and Packet Loss (%).
- **Spreadsheet Ready:** Outputs directly to `internet_speeds.csv` in the same folder as the script—ready to open in Excel or import into Google Sheets.
- **Safe Appending:** Automatically creates the CSV file with headers on first run and appends new rows without overwriting past data.
- **Error Handling:** Logs dropped connections or timeouts cleanly instead of crashing the script.

## Prerequisites
1. Open **PowerShell** (or **Windows Terminal**) and install the official Ookla Speedtest CLI:
   ```powershell
   winget install Ookla.Speedtest.CLI
   ```
2. Close and reopen PowerShell, then run `speedtest` once manually and type `YES` to accept Ookla's license agreement:
   ```powershell
   speedtest
   ```

## Usage
1. Download `speedlog.ps1` and save it to any folder on your PC (e.g., `Documents`).
2. **Option A (File Explorer):** Right-click `speedlog.ps1` and select **Run with PowerShell**.
3. **Option B (Terminal):** If Windows execution policies block right-clicking, open PowerShell in the script's folder and run:
   ```powershell
   powershell -ExecutionPolicy Bypass -File ".\speedlog.ps1"
   ```
4. Leave the PowerShell window open in the background while logging. Press `Ctrl + C` or close the window at any time to stop.
5. To view data easily go to google sheets and import the log file. It will automatically format it.

## Customization
Open `speedlog.ps1` in Notepad to adjust the test interval (`$DelaySeconds`) or output filename (`$LogFile`). By default, the script runs every **60 seconds** (`60`):

Change `$DelaySeconds` to `1800` (30 minutes) or `3600` (1 hour) for long-term monitoring, as each test uses roughly 150–500 MB of data and temporarily saturates your bandwidth.


```powershell
# Examples: 60 = 1 min | 600 = 10 mins | 1800 = 30 mins | 3600 = 1 hour
$DelaySeconds = 60
$LogFile = "$PSScriptRoot\internet_speeds.csv"
```


