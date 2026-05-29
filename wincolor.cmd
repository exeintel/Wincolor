@echo off
title wincolor
setlocal enabledelayedexpansion

:: Check for administrator privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Run the script as administrator!
    pause
    exit /b
)

:menu
cls
set "choice="
echo ===========================================
echo       ======== exeintel color win ========
echo       Developed by exeintel 
echo ===========================================
echo  0 - Restart PC (6 second timer)
echo  1 - Exit program
echo  2 - Default selection color
echo  3 - Red selection color
echo  4 - Blue selection color
echo  5 - Yellow selection color
echo  6 - Green selection color
echo  7 - Pink selection color
echo  8 - Gray selection color
echo  9 - Black selection color
echo 10 - White selection color
echo 11 - Light green selection color
echo 12 - Light gray selection color
echo 13 - Orange selection color
echo 14 - Purple selection color
echo 15 - Crimson selection color
echo 16 - Custom color from palette dialog
echo 17 - Manual RGB color configuration
echo 18 - Restart Explorer (Explorer.exe)
echo 19 - Change program text color
echo 20 - Show registry path
echo ===========================================
set /p choice="Select action (0-20): "

if "!choice!"=="0" goto restart_pc
if "!choice!"=="1" exit /b
if "!choice!"=="2" set "_r=0" && set "_g=120" && set "_b=215" && set "_name=default" && goto do_apply
if "!choice!"=="3" set "_r=255" && set "_g=0" && set "_b=0" && set "_name=red" && goto do_apply
if "!choice!"=="4" set "_r=0" && set "_g=0" && set "_b=255" && set "_name=blue" && goto do_apply
if "!choice!"=="5" set "_r=255" && set "_g=255" && set "_b=0" && set "_name=yellow" && goto do_apply
if "!choice!"=="6" set "_r=0" && set "_g=255" && set "_b=0" && set "_name=green" && goto do_apply
if "!choice!"=="7" set "_r=255" && set "_g=0" && set "_b=255" && set "_name=pink" && goto do_apply
if "!choice!"=="8" set "_r=128" && set "_g=128" && set "_b=128" && set "_name=gray" && goto do_apply
if "!choice!"=="9" set "_r=0" && set "_g=0" && set "_b=0" && set "_name=black" && goto do_apply
if "!choice!"=="10" set "_r=255" && set "_g=255" && set "_b=255" && set "_name=white" && goto do_apply
if "!choice!"=="11" set "_r=144" && set "_g=238" && set "_b=144" && set "_name=light green" && goto do_apply
if "!choice!"=="12" set "_r=192" && set "_g=192" && set "_b=192" && set "_name=light gray" && goto do_apply
if "!choice!"=="13" set "_r=255" && set "_g=165" && set "_b=0" && set "_name=orange" && goto do_apply
if "!choice!"=="14" set "_r=128" && set "_g=0" && set "_b=128" && set "_name=purple" && goto do_apply
if "!choice!"=="15" set "_r=128" && set "_g=0" && set "_b=0" && set "_name=crimson" && goto do_apply
if "!choice!"=="16" goto color_picker
if "!choice!"=="17" goto manual_rgb
if "!choice!"=="18" goto restart_explorer
if "!choice!"=="19" goto text_color_menu
if "!choice!"=="20" goto show_registry

echo Invalid choice! Please try again.
pause
goto menu

:: ============================================================================
:: Apply color to registry
:: ============================================================================
:do_apply
reg add "HKCU\Control Panel\Colors" /v "Hilight" /d "%_r% %_g% %_b%" /f
reg add "HKCU\Control Panel\Colors" /v "HotTrackingColor" /d "%_r% %_g% %_b%" /f
if "!_name!"=="" (
    echo Selection color changed to RGB: !_r! !_g! !_b!
) else (
    echo Selection color changed to !_name! (RGB: !_r! !_g! !_b!)
)
echo Registry path: HKEY_CURRENT_USER\Control Panel\Colors
echo.
set /p "_restart=Restart Explorer to apply changes? (Y/N): "
if /i "!_restart!"=="y" (
    taskkill /f /im explorer.exe >nul
    start explorer.exe
    echo Explorer restarted.
)
pause
goto menu

:: ============================================================================
:: Restart PC
:: ============================================================================
:restart_pc
cls
echo ===========================================
echo            Restart PC
echo ===========================================
echo WARNING: The PC will restart in 6 seconds.
echo Press Ctrl+C to cancel.
echo.
shutdown /r /t 6
echo Restart scheduled.
pause
exit

:: ============================================================================
:: Color picker via PowerShell
:: ============================================================================
:color_picker
cls
echo ===========================================
echo       Custom Color Selection (Palette)
echo ===========================================
echo Opening color selection dialog...
echo.

set "_ps_file=%temp%\wincolor_colorpicker.ps1"

(
echo Add-Type -AssemblyName System.Windows.Forms
echo $d = New-Object Windows.Forms.ColorDialog
echo $d.AllowFullOpen = $true
echo if ($d.ShowDialog() -eq 'OK') {
echo     Write-Output "$($d.Color.R) $($d.Color.G) $($d.Color.B)"
echo } else {
echo     Write-Output "CANCELLED"
echo }
) > "%_ps_file%"

set "_r="
for /f "tokens=1-3" %%a in ('powershell -NoProfile -ExecutionPolicy Bypass -File "%_ps_file%"') do (
    set "_r=%%a"
    set "_g=%%b"
    set "_b=%%c"
)

del "%_ps_file%"

if not defined _r (
    echo Color selection cancelled or failed.
    pause
    goto menu
)

if "!_r!"=="CANCELLED" (
    echo Color selection cancelled.
    pause
    goto menu
)

set "_name="
goto do_apply

:: ============================================================================
:: Manual RGB configuration
:: ============================================================================
:manual_rgb
cls
echo ===========================================
echo    Manual RGB Selection Color Configuration
echo ===========================================
echo Enter the RGB values below.
echo Enter 'b' or press Enter without typing to go back.
echo.

set "_r="
set /p "_r=Enter Red value (0-255): "
if /i "!_r!"=="" goto menu
if /i "!_r!"=="b" goto menu

set "_g="
set /p "_g=Enter Green value (0-255): "
if /i "!_g!"=="" goto menu
if /i "!_g!"=="b" goto menu

set "_b="
set /p "_b=Enter Blue value (0-255): "
if /i "!_b!"=="" goto menu
if /i "!_b!"=="b" goto menu

:: Validate numeric values
set "_valid=1"
echo !_r!| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 set "_valid=0"
echo !_g!| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 set "_valid=0"
echo !_b!| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 set "_valid=0"

if !_valid!==0 (
    echo Error: All values must be numbers.
    pause
    goto manual_rgb
)

:: Validate range
if !_r! lss 0 set "_valid=0"
if !_r! gtr 255 set "_valid=0"
if !_g! lss 0 set "_valid=0"
if !_g! gtr 255 set "_valid=0"
if !_b! lss 0 set "_valid=0"
if !_b! gtr 255 set "_valid=0"

if !_valid!==0 (
    echo Error: Values must be between 0 and 255.
    pause
    goto manual_rgb
)

set "_name="
goto do_apply

:: ============================================================================
:: Restart Explorer
:: ============================================================================
:restart_explorer
cls
echo ===========================================
echo          Restart Explorer
echo ===========================================
echo Stopping Explorer...
taskkill /f /im explorer.exe >nul
echo Starting new Explorer instance...
start explorer.exe
echo Explorer restarted successfully!
echo Selection color changes should now be visible.
pause
goto menu

:: ============================================================================
:: Text color menu
:: ============================================================================
:text_color_menu
cls
echo ===========================================
echo       Change Program Text Color
echo ===========================================
echo  0 - Back to main menu
echo  1 - Default (white on black)
echo  2 - Red
echo  3 - Blue
echo  4 - Yellow
echo  5 - Green
echo  6 - Gray
echo  7 - Pink
echo ===========================================
set /p "_text_choice=Select text color (0-7): "

if "!_text_choice!"=="0" goto menu
if "!_text_choice!"=="1" color 07 && echo Text color changed to default. && pause && goto text_color_menu
if "!_text_choice!"=="2" color 0C && echo Text color changed to red. && pause && goto text_color_menu
if "!_text_choice!"=="3" color 09 && echo Text color changed to blue. && pause && goto text_color_menu
if "!_text_choice!"=="4" color 0E && echo Text color changed to yellow. && pause && goto text_color_menu
if "!_text_choice!"=="5" color 0A && echo Text color changed to green. && pause && goto text_color_menu
if "!_text_choice!"=="6" color 08 && echo Text color changed to gray. && pause && goto text_color_menu
if "!_text_choice!"=="7" color 0D && echo Text color changed to pink. && pause && goto text_color_menu

echo Invalid choice!
pause
goto text_color_menu

:: ============================================================================
:: Show registry path
:: ============================================================================
:show_registry
cls
echo ===========================================
echo          Registry Information
echo ===========================================
echo Path:
echo   HKEY_CURRENT_USER\Control Panel\Colors
echo.
echo Registry keys used:
echo   Hilight          - Selection background color (RGB)
echo   HotTrackingColor - Selection text/hover color (RGB)
echo.
echo Note: Changes take effect after restarting Explorer
echo       or logging off / restarting the system.
echo.
echo You can view current values with:
echo   reg query "HKCU\Control Panel\Colors" /v Hilight
echo   reg query "HKCU\Control Panel\Colors" /v HotTrackingColor
pause
goto menu
