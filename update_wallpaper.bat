@echo off
setlocal
set "GIT_TERMINAL_PROMPT=0"
set "GCM_INTERACTIVE=Never"
set "GIT_PAGER=cat"
cd /d "%~dp0" || goto failed
where git >nul 2>&1 || goto nogit
echo Updating Runpad Wallpaper...
git -c credential.interactive=false pull --ff-only <nul
if errorlevel 1 goto failed
echo Update completed. Reload the wallpaper in Runpad.
exit 0
:nogit
echo Git is not available in PATH.
:failed
echo Update failed. See the messages above.
exit 1
