@echo off
setlocal EnableDelayedExpansion

:: Destination folder
set "DEST=C:\Call of Duty Modern Warfare 3"

:: Get Steam installation path
for /f "tokens=2,*" %%A in ('reg query "HKCU\Software\Valve\Steam" /v SteamPath 2^>nul') do (
    set "SteamPath=%%B"
	set "SteamPath=!SteamPath:/=\!"
)

if not defined SteamPath (
    echo Steam installation path not found.
	pause
    exit
)

if not exist "!SteamPath!" (
    echo Steam installation directory does not exist: !SteamPath!
	pause
    exit
)

:: Source folders
set "DEPOT_42682=%SteamPath%\steamapps\content\app_42750\depot_42682"
set "DEPOT_42683=%SteamPath%\steamapps\content\app_42750\depot_42683"
set "DEPOT_42751=%SteamPath%\steamapps\content\app_42750\depot_42751"

for %%D in (DEPOT_42682 DEPOT_42683 DEPOT_42751) do (
    if not exist "!%%D!" (
        echo Directory does not exist: !%%D!
        pause
        exit
    )
)

echo.
echo Merging folders...
echo.

:: Create destination folder if it doesn't exist
if not exist "%DEST%" mkdir "%DEST%"

:: Merge folders
robocopy "%DEPOT_42682%" "%DEST%" /E /MOVE /R:1 /W:1
robocopy "%DEPOT_42683%" "%DEST%" /E /MOVE /R:1 /W:1
robocopy "%DEPOT_42751%" "%DEST%" /E /MOVE /R:1 /W:1

echo.
echo ======================================================================
echo Completed! Folders merged to:
echo %DEST%
echo ======================================================================
echo.
explorer "%DEST%"
pause
