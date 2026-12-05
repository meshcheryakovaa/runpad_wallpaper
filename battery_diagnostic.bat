@echo off
setlocal
cd /d "%~dp0" || exit 1
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $r=@{stamp=[long]([datetime]::UtcNow-[datetime]'1970-01-01').TotalMilliseconds}; try { $b=Get-CimInstance -ClassName Win32_Battery -ErrorAction Stop | Select-Object -First 1; if ($null -eq $b) { throw 'No battery returned by CIM' }; $r.cim=@{level=$b.EstimatedChargeRemaining; minutes=$b.EstimatedRunTime; status=$b.BatteryStatus} } catch { $r.cim=@{error=$_.Exception.Message} }; $json=ConvertTo-Json -InputObject $r -Depth 4 -Compress; $file=Join-Path (Get-Location) 'battery_diagnostic_data.js'; Set-Content -LiteralPath $file -Value ('window.receiveBatteryDiagnostic('+ $json + ');') -Encoding UTF8" <nul
exit %errorlevel%
