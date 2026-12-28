@echo off
setlocal
cd /d "%~dp0"
echo Close the game and disable your regular TM Webhooks plugin before testing.
echo Only the separate tm-webhooks-dev.op file will be installed.
echo.
if not exist "tm-webhooks-dev.op" (
  echo Extract the whole ZIP before running this installer.
  pause
  exit /b 1
)
set "installed="
for %%G in (Next Turbo) do (
  if exist "%USERPROFILE%\Openplanet%%G\Plugins\" (
    echo Installing into Openplanet%%G...
    copy /-Y "tm-webhooks-dev.op" "%USERPROFILE%\Openplanet%%G\Plugins\tm-webhooks-dev.op"
    if not errorlevel 1 set "installed=1"
  )
)
if not defined installed (
  echo No default installation found. Use Openplanet's plugin folder option
  echo and copy tm-webhooks-dev.op into Plugins for each game.
)
echo.
echo Start RaceReceiver.exe and keep its console open.
echo Enable Developer signature mode in Openplanet, then reload the plugin.
echo Choose TM Webhooks diagnostics and Start capture.
pause
