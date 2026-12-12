@echo off
cd /d "%~dp0"
title Archii - Sorry
setlocal
for /f "tokens=*" %%A in ('powershell -NoProfile -Command "(Get-NetIPAddress -AddressFamily IPv4 ^| Where-Object { $_.IPAddress -notlike '127.*' -and $_.InterfaceOperationalStatus -eq 'Up' } ^| Select-Object -First 1 -ExpandProperty IPAddress)"') do set "PHONEIP=%%A"
echo.
echo  ARCHII - APOLOGY PAGE
echo  ----------------------------------------
if defined PHONEIP (
  echo  Same Wi-Fi phone link: http://%PHONEIP%:8000
) else (
  echo  Couldn't detect the Wi-Fi IP. Run ipconfig to find it.
)
echo  Keep this window open. Press Ctrl+C to stop.
echo  ----------------------------------------
echo.
python -m http.server 8000 --bind 0.0.0.0
pause
