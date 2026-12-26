# Change this number to adjust the delay in seconds (60 = 1 min, 1800 = 30 mins)
$DelaySeconds = 60
$LogFile = "$PSScriptRoot\internet_speeds.csv"

# Create the file and add column headers only if it doesn't exist yet
if (-not (Test-Path $LogFile)) {
    "Timestamp,Ping_ms,Jitter_ms,Download_Mbps,Upload_Mbps,PacketLoss" | Out-File -FilePath $LogFile -Encoding utf8
}

Write-Host "Saving results to: $LogFile" -ForegroundColor Green
Write-Host "Testing every $($DelaySeconds / 60) minutes. Leave this window open (press Ctrl+C to stop)." -ForegroundColor Cyan

while ($true) {
    $Time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Write-Host "[$Time] Running test..." -NoNewline

    try {
        $Result = speedtest --accept-license --accept-gdpr --format=json | ConvertFrom-Json
        $Ping = [math]::Round($Result.ping.latency, 2)
        $Jitter = [math]::Round($Result.ping.jitter, 2)
        $Down = [math]::Round(($Result.download.bandwidth * 8) / 1000000, 2)
        $Up = [math]::Round(($Result.upload.bandwidth * 8) / 1000000, 2)
        $Loss = if ($null -ne $Result.packetLoss) { $Result.packetLoss } else { 0 }

        "$Time,$Ping,$Jitter,$Down,$Up,$Loss" | Out-File -FilePath $LogFile -Append -Encoding utf8
        Write-Host " Done! Ping: ${Ping}ms | Down: ${Down} Mbps | Up: ${Up} Mbps" -ForegroundColor White
    }
    catch {
        "$Time,ERROR,ERROR,0,0,100" | Out-File -FilePath $LogFile -Append -Encoding utf8
        Write-Host " Connection failed or timed out (logged as ERROR)." -ForegroundColor Red
    }

    Start-Sleep -Seconds $DelaySeconds
}
