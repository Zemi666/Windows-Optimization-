@echo off
chcp 65001 >nul
title Ультра-оптимизация Windows 10 (25 функций)

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Требуются права администратора!
    pause
    exit
)

:menu
cls
echo ================================
echo   УЛЬТРА-ОПТИМИЗАЦИЯ (25 функций)
echo ================================
echo  1. Отключить телеметрию и DiagTrack
echo  2. Отключить SysMain (Superfetch)
echo  3. Отключить Windows Search (WSearch)
echo  4. Отключить Game Bar и DVR
echo  5. Отключить визуальные эффекты
echo  6. Очистить временные файлы и Prefetch
echo  7. Сетевые твики (Nagle off, QoS 0)
echo  8. Отключить задачи планировщика телеметрии
echo  9. Отключить Cortana
echo 10. Отключить рекламу в Пуске
echo 11. Отключить фоновые приложения
echo 12. Отключить автозапуск OneDrive
echo 13. Отключить Xbox-службы
echo 14. Отключить RetailDemo и MapsBroker
echo 15. Отключить PhoneSvc и TabletInputService
echo 16. Отключить WbioSrvc и SensorService
echo 17. Отключить SharedAccess (ICS)
echo 18. Отключить lfsvc (геолокация)
echo 19. Отключить WMPNetworkSvc
echo 20. Отключить Windows Error Reporting
echo 21. Отключить Superfetch-задачи
echo 22. Ускорить меню и анимации
echo 23. Отключить гибернацию (hiberfil)
echo 24. Очистить кэш NVIDIA и D3D
echo 25. Отключить доставку обновлений (P2P)
echo 26. Выход
echo ================================
set /p choice=Выбери пункт (1-26): 

if "%choice%"=="1" goto f1
if "%choice%"=="2" goto f2
if "%choice%"=="3" goto f3
if "%choice%"=="4" goto f4
if "%choice%"=="5" goto f5
if "%choice%"=="6" goto f6
if "%choice%"=="7" goto f7
if "%choice%"=="8" goto f8
if "%choice%"=="9" goto f9
if "%choice%"=="10" goto f10
if "%choice%"=="11" goto f11
if "%choice%"=="12" goto f12
if "%choice%"=="13" goto f13
if "%choice%"=="14" goto f14
if "%choice%"=="15" goto f15
if "%choice%"=="16" goto f16
if "%choice%"=="17" goto f17
if "%choice%"=="18" goto f18
if "%choice%"=="19" goto f19
if "%choice%"=="20" goto f20
if "%choice%"=="21" goto f21
if "%choice%"=="22" goto f22
if "%choice%"=="23" goto f23
if "%choice%"=="24" goto f24
if "%choice%"=="25" goto f25
if "%choice%"=="26" exit
goto menu

:f1
echo Отключение телеметрии...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v MaxTelemetryAllowed /t REG_DWORD /d 0 /f >nul 2>&1
sc config DiagTrack start= disabled >nul 2>&1
sc stop DiagTrack >nul 2>&1
sc config dmwappushservice start= disabled >nul 2>&1
sc stop dmwappushservice >nul 2>&1
echo Готово.
pause
goto menu

:f2
echo Отключение SysMain...
sc config SysMain start= disabled >nul 2>&1
sc stop SysMain >nul 2>&1
echo Готово.
pause
goto menu

:f3
echo Отключение Windows Search...
sc config WSearch start= disabled >nul 2>&1
sc stop WSearch >nul 2>&1
echo Готово.
pause
goto menu

:f4
echo Отключение Game Bar и DVR...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v AllowGameDVR /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\GameBar" /v ShowStartupPanel /t REG_DWORD /d 0 /f >nul 2>&1
echo Готово.
pause
goto menu

:f5
echo Отключение визуальных эффектов...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ListviewAlphaSelect /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ListviewShadow /t REG_DWORD /d 0 /f >nul 2>&1
echo Готово. Перезагрузка для вступления в силу.
pause
goto menu

:f6
echo Очистка временных файлов...
del /f /s /q %temp%\*.* >nul 2>&1
del /f /s /q C:\Windows\Temp\*.* >nul 2>&1
del /f /s /q C:\Windows\Prefetch\*.* >nul 2>&1
del /f /s /q C:\Windows\SoftwareDistribution\Download\*.* >nul 2>&1
del /f /s /q %localappdata%\Microsoft\Windows\INetCache\*.* >nul 2>&1
del /f /s /q %localappdata%\D3DSCache\*.* >nul 2>&1
del /f /s /q %localappdata%\NVIDIA\DXCache\*.* >nul 2>&1
del /f /s /q %localappdata%\NVIDIA\GLCache\*.* >nul 2>&1
ipconfig /flushdns >nul 2>&1
echo Готово.
pause
goto menu

:f7
echo Сетевые твики...
netsh int tcp set global autotuninglevel=disabled >nul 2>&1
netsh int tcp set global chimney=enabled >nul 2>&1
netsh int tcp set global rss=enabled >nul 2>&1
netsh int tcp set global ecncapability=disabled >nul 2>&1
netsh int tcp set global timestamps=disabled >nul 2>&1
netsh int tcp set heuristics disabled >nul 2>&1
for /f "tokens=*" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces" /s /f "DhcpIPAddress" ^| findstr "HKEY"') do (
    reg add "%%a" /v TcpAckFrequency /t REG_DWORD /d 1 /f >nul 2>&1
    reg add "%%a" /v TCPNoDelay /t REG_DWORD /d 1 /f >nul 2>&1
)
echo Готово.
pause
goto menu

:f8
echo Отключение задач планировщика телеметрии...
schtasks /Change /TN "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Feedback\Siuf\DmClient" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Feedback\Siuf\DmClientOnScenarioDownload" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Windows Error Reporting\QueueReporting" /Disable >nul 2>&1
echo Готово.
pause
goto menu

:f9
echo Отключение Cortana...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 0 /f >nul 2>&1
echo Готово.
pause
goto menu

:f10
echo Отключение рекламы в Пуске...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338388Enabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338389Enabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SystemPaneSuggestionsEnabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SilentInstalledAppsEnabled /t REG_DWORD /d 0 /f >nul 2>&1
echo Готово.
pause
goto menu

:f11
echo Отключение фоновых приложений...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v GlobalUserDisabled /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v BackgroundAppGlobalToggle /t REG_DWORD /d 0 /f >nul 2>&1
echo Готово.
pause
goto menu

:f12
echo Отключение автозапуска OneDrive...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v OneDrive /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v OneDrive /f >nul 2>&1
echo Готово.
pause
goto menu

:f13
echo Отключение Xbox-служб...
sc config XblAuthManager start= disabled >nul 2>&1
sc stop XblAuthManager >nul 2>&1
sc config XblGameSave start= disabled >nul 2>&1
sc stop XblGameSave >nul 2>&1
sc config XboxNetApiSvc start= disabled >nul 2>&1
sc stop XboxNetApiSvc >nul 2>&1
sc config XboxGipSvc start= disabled >nul 2>&1
sc stop XboxGipSvc >nul 2>&1
echo Готово.
pause
goto menu

:f14
echo Отключение RetailDemo и MapsBroker...
sc config RetailDemo start= disabled >nul 2>&1
sc stop RetailDemo >nul 2>&1
sc config MapsBroker start= disabled >nul 2>&1
sc stop MapsBroker >nul 2>&1
echo Готово.
pause
goto menu

:f15
echo Отключение PhoneSvc и TabletInputService...
sc config PhoneSvc start= disabled >nul 2>&1
sc stop PhoneSvc >nul 2>&1
sc config TabletInputService start= disabled >nul 2>&1
sc stop TabletInputService >nul 2>&1
echo Готово.
pause
goto menu

:f16
echo Отключение WbioSrvc и SensorService...
sc config WbioSrvc start= disabled >nul 2>&1
sc stop WbioSrvc >nul 2>&1
sc config SensorService start= disabled >nul 2>&1
sc stop SensorService >nul 2>&1
echo Готово.
pause
goto menu

:f17
echo Отключение SharedAccess (ICS)...
sc config SharedAccess start= disabled >nul 2>&1
sc stop SharedAccess >nul 2>&1
echo Готово.
pause
goto menu

:f18
echo Отключение lfsvc (геолокация)...
sc config lfsvc start= disabled >nul 2>&1
sc stop lfsvc >nul 2>&1
echo Готово.
pause
goto menu

:f19
echo Отключение WMPNetworkSvc...
sc config WMPNetworkSvc start= disabled >nul 2>&1
sc stop WMPNetworkSvc >nul 2>&1
echo Готово.
pause
goto menu

:f20
echo Отключение Windows Error Reporting...
sc config WerSvc start= disabled >nul 2>&1
sc stop WerSvc >nul 2>&1
echo Готово.
pause
goto menu

:f21
echo Отключение Superfetch-задач...
schtasks /Change /TN "\Microsoft\Windows\Sysmain\HybridDriveCachePrepopulate" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Sysmain\HybridDriveCacheRebalance" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Sysmain\ResPriStaticDbSync" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Sysmain\WsSwapAssessmentTask" /Disable >nul 2>&1
echo Готово.
pause
goto menu

:f22
echo Ускорение меню и анимаций...
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f >nul 2>&1
reg add "HKCU\Control Panel\Desktop" /v DragFullWindows /t REG_SZ /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations /t REG_DWORD /d 0 /f >nul 2>&1
echo Готово.
pause
goto menu

:f23
echo Отключение гибернации...
powercfg -h off >nul 2>&1
echo Готово. hiberfil.sys удалён.
pause
goto menu

:f24
echo Очистка кэша NVIDIA и D3D...
del /f /s /q %localappdata%\NVIDIA\DXCache\*.* >nul 2>&1
del /f /s /q %localappdata%\NVIDIA\GLCache\*.* >nul 2>&1
del /f /s /q %localappdata%\D3DSCache\*.* >nul 2>&1
echo Готово.
pause
goto menu

:f25
echo Отключение доставки обновлений (P2P)...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v DODownloadMode /t REG_DWORD /d 0 /f >nul 2>&1
echo Готово.
pause
goto menu