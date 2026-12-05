@echo off
setlocal
title Runpad Wallpaper Update
cd /d "%~dp0" || goto failed
where git >nul 2>&1 || goto nogit
echo Updating Runpad Wallpaper...
git pull --ff-only
if errorlevel 1 goto failed
echo.
echo Update completed. Reload the wallpaper in Runpad.
pause
exit /b 0
:nogit
echo Git is not available in PATH.
:failed
echo Update failed. See the messages above.
pause
exit /b 1
