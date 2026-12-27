@echo off
chcp 65001 >nul
title Ultra Optimizer v1.0.0
color 0A

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo  [ОШИБКА] Требуются права администратора!
    echo  Нажми правой кнопкой -^> Запуск от имени администратора
    echo.
    pause
    exit
)

:menu
cls
echo.
echo  ╔══════════════════════════════════════════════════════════════╗
echo  ║                                                              ║
echo  ║          ULTRA OPTIMIZER  v1.0.0  (35 функций)               ║
echo  ║          Windows 10 22H2  -  i3-4170 / GTX 1050 Ti            ║
echo  ║                                                              ║
echo  ╚══════════════════════════════════════════════════════════════╝
echo.
echo  ┌──────────────────────────────────────────────────────────────┐
echo  │  [1]  ТЕЛЕМЕТРИЯ И КОНФИДЕНЦИАЛЬНОСТЬ                        │
echo  │  [2]  СЛУЖБЫ И ФОНОВЫЕ ПРОЦЕССЫ                              │
echo  │  [3]  СЕТЬ И ЗАДЕРЖКИ                                        │
echo  │  [4]  ИГРЫ И ГРАФИКА                                         │
echo  │  [5]  ОЧИСТКА И SSD                                          │
echo  │  [6]  ИНТЕРФЕЙС И ЮЗАБИЛИТИ                                  │
echo  │  [7]  ПЛАНИРОВЩИК ЗАДАЧ                                       │
echo  │  [8]  ПИТАНИЕ И USB (без планов питания)                     │
echo  │  [9]  ДИАГНОСТИКА                                            │
echo  │  [0]  ВЫХОД                                                  │
echo  └──────────────────────────────────────────────────────────────┘
echo.
set /p choice=  Выбери раздел: 

if "%choice%"=="1" goto cat1
if "%choice%"=="2" goto cat2
if "%choice%"=="3" goto cat3
if "%choice%"=="4" goto cat4
if "%choice%"=="5" goto cat5
if "%choice%"=="6" goto cat6
if "%choice%"=="7" goto cat7
if "%choice%"=="8" goto cat8
if "%choice%"=="9" goto cat9
if "%choice%"=="0" exit
goto menu

:: ============================================================
::  РАЗДЕЛ 1 - ТЕЛЕМЕТРИЯ (5 функций)
:: ============================================================
:cat1
cls
echo.
echo  ╔══════════════════════════════════════════════════════════════╗
echo  ║  [1] ТЕЛЕМЕТРИЯ И КОНФИДЕНЦИАЛЬНОСТЬ                         ║
echo  ╚══════════════════════════════════════════════════════════════╝
echo.
echo   [1] Отключить телеметрию (AllowTelemetry = 0)
echo   [2] Отключить DiagTrack и dmwappushservice
echo   [3] Отключить Cortana
echo   [4] Отключить рекламу в Пуске
echo   [5] Отключить фоновые приложения
echo   [6] Отключить доставку обновлений (P2P)
echo   [0] Назад
echo.
set /p c1=  Выбери: 

if "%c1%"=="1" goto t1
if "%c1%"=="2" goto t2
if "%c1%"=="3" goto t3
if "%c1%"=="4" goto t4
if "%c1%"=="5" goto t5
if "%c1%"=="6" goto t6
if "%c1%"=="0" goto menu
goto cat1

:t1
echo.
echo  [*] Отключение телеметрии...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v MaxTelemetryAllowed /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Готово.
pause
goto cat1

:t2
echo.
echo  [*] Отключение DiagTrack и dmwappushservice...
sc config DiagTrack start= disabled >nul 2>&1
sc stop DiagTrack >nul 2>&1
sc config dmwappushservice start= disabled >nul 2>&1
sc stop dmwappushservice >nul 2>&1
echo  [+] Готово.
pause
goto cat1

:t3
echo.
echo  [*] Отключение Cortana...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Готово.
pause
goto cat1

:t4
echo.
echo  [*] Отключение рекламы в Пуске...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338388Enabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338389Enabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SystemPaneSuggestionsEnabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SilentInstalledAppsEnabled /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Готово.
pause
goto cat1

:t5
echo.
echo  [*] Отключение фоновых приложений...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v GlobalUserDisabled /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v BackgroundAppGlobalToggle /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Готово.
pause
goto cat1

:t6
echo.
echo  [*] Отключение доставки обновлений (P2P)...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /v DODownloadMode /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Готово.
pause
goto cat1

:: ============================================================
::  РАЗДЕЛ 2 - СЛУЖБЫ (8 функций)
:: ============================================================
:cat2
cls
echo.
echo  ╔══════════════════════════════════════════════════════════════╗
echo  ║  [2] СЛУЖБЫ И ФОНОВЫЕ ПРОЦЕССЫ                               ║
echo  ╚══════════════════════════════════════════════════════════════╝
echo.
echo   [1] Отключить SysMain (Superfetch)
echo   [2] Отключить Windows Search (WSearch)
echo   [3] Отключить Xbox-службы
echo   [4] Отключить RetailDemo и MapsBroker
echo   [5] Отключить PhoneSvc и TabletInputService
echo   [6] Отключить WbioSrvc и SensorService
echo   [7] Отключить SharedAccess (ICS)
echo   [8] Отключить lfsvc (геолокация)
echo   [9] Отключить WMPNetworkSvc
echo  [10] Отключить Windows Error Reporting
echo   [0] Назад
echo.
set /p c2=  Выбери: 

if "%c2%"=="1" goto s1
if "%c2%"=="2" goto s2
if "%c2%"=="3" goto s3
if "%c2%"=="4" goto s4
if "%c2%"=="5" goto s5
if "%c2%"=="6" goto s6
if "%c2%"=="7" goto s7
if "%c2%"=="8" goto s8
if "%c2%"=="9" goto s9
if "%c2%"=="10" goto s10
if "%c2%"=="0" goto menu
goto cat2

:s1
echo.
echo  [*] Отключение SysMain...
sc config SysMain start= disabled >nul 2>&1
sc stop SysMain >nul 2>&1
echo  [+] Готово.
pause
goto cat2

:s2
echo.
echo  [*] Отключение Windows Search...
sc config WSearch start= disabled >nul 2>&1
sc stop WSearch >nul 2>&1
echo  [+] Готово.
pause
goto cat2

:s3
echo.
echo  [*] Отключение Xbox-служб...
sc config XblAuthManager start= disabled >nul 2>&1
sc stop XblAuthManager >nul 2>&1
sc config XblGameSave start= disabled >nul 2>&1
sc stop XblGameSave >nul 2>&1
sc config XboxNetApiSvc start= disabled >nul 2>&1
sc stop XboxNetApiSvc >nul 2>&1
sc config XboxGipSvc start= disabled >nul 2>&1
sc stop XboxGipSvc >nul 2>&1
echo  [+] Готово.
pause
goto cat2

:s4
echo.
echo  [*] Отключение RetailDemo и MapsBroker...
sc config RetailDemo start= disabled >nul 2>&1
sc stop RetailDemo >nul 2>&1
sc config MapsBroker start= disabled >nul 2>&1
sc stop MapsBroker >nul 2>&1
echo  [+] Готово.
pause
goto cat2

:s5
echo.
echo  [*] Отключение PhoneSvc и TabletInputService...
sc config PhoneSvc start= disabled >nul 2>&1
sc stop PhoneSvc >nul 2>&1
sc config TabletInputService start= disabled >nul 2>&1
sc stop TabletInputService >nul 2>&1
echo  [+] Готово.
pause
goto cat2

:s6
echo.
echo  [*] Отключение WbioSrvc и SensorService...
sc config WbioSrvc start= disabled >nul 2>&1
sc stop WbioSrvc >nul 2>&1
sc config SensorService start= disabled >nul 2>&1
sc stop SensorService >nul 2>&1
echo  [+] Готово.
pause
goto cat2

:s7
echo.
echo  [*] Отключение SharedAccess...
sc config SharedAccess start= disabled >nul 2>&1
sc stop SharedAccess >nul 2>&1
echo  [+] Готово.
pause
goto cat2

:s8
echo.
echo  [*] Отключение lfsvc...
sc config lfsvc start= disabled >nul 2>&1
sc stop lfsvc >nul 2>&1
echo  [+] Готово.
pause
goto cat2

:s9
echo.
echo  [*] Отключение WMPNetworkSvc...
sc config WMPNetworkSvc start= disabled >nul 2>&1
sc stop WMPNetworkSvc >nul 2>&1
echo  [+] Готово.
pause
goto cat2

:s10
echo.
echo  [*] Отключение Windows Error Reporting...
sc config WerSvc start= disabled >nul 2>&1
sc stop WerSvc >nul 2>&1
echo  [+] Готово.
pause
goto cat2

:: ============================================================
::  РАЗДЕЛ 3 - СЕТЬ (4 функции)
:: ============================================================
:cat3
cls
echo.
echo  ╔══════════════════════════════════════════════════════════════╗
echo  ║  [3] СЕТЬ И ЗАДЕРЖКИ                                         ║
echo  ╚══════════════════════════════════════════════════════════════╝
echo.
echo   [1] Отключить autotuninglevel (снижение задержки)
echo   [2] Включить chimney и RSS
echo   [3] Отключить ECN и timestamps
echo   [4] Отключить Nagle (TcpAckFrequency, TCPNoDelay)
echo   [5] Сбросить DNS-кэш
echo   [6] Сбросить прокси WinHTTP
echo   [0] Назад
echo.
set /p c3=  Выбери: 

if "%c3%"=="1" goto n1
if "%c3%"=="2" goto n2
if "%c3%"=="3" goto n3
if "%c3%"=="4" goto n4
if "%c3%"=="5" goto n5
if "%c3%"=="6" goto n6
if "%c3%"=="0" goto menu
goto cat3

:n1
echo.
echo  [*] Отключение autotuninglevel...
netsh int tcp set global autotuninglevel=disabled >nul 2>&1
echo  [+] Готово.
pause
goto cat3

:n2
echo.
echo  [*] Включение chimney и RSS...
netsh int tcp set global chimney=enabled >nul 2>&1
netsh int tcp set global rss=enabled >nul 2>&1
echo  [+] Готово.
pause
goto cat3

:n3
echo.
echo  [*] Отключение ECN и timestamps...
netsh int tcp set global ecncapability=disabled >nul 2>&1
netsh int tcp set global timestamps=disabled >nul 2>&1
netsh int tcp set heuristics disabled >nul 2>&1
echo  [+] Готово.
pause
goto cat3

:n4
echo.
echo  [*] Отключение Nagle...
for /f "tokens=*" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces" /s /f "DhcpIPAddress" ^| findstr "HKEY"') do (
    reg add "%%a" /v TcpAckFrequency /t REG_DWORD /d 1 /f >nul 2>&1
    reg add "%%a" /v TCPNoDelay /t REG_DWORD /d 1 /f >nul 2>&1
)
echo  [+] Готово.
pause
goto cat3

:n5
echo.
echo  [*] Сброс DNS-кэша...
ipconfig /flushdns >nul 2>&1
echo  [+] Готово.
pause
goto cat3

:n6
echo.
echo  [*] Сброс прокси WinHTTP...
netsh winhttp reset proxy >nul 2>&1
echo  [+] Готово.
pause
goto cat3

:: ============================================================
::  РАЗДЕЛ 4 - ИГРЫ И ГРАФИКА (3 функции)
:: ============================================================
:cat4
cls
echo.
echo  ╔══════════════════════════════════════════════════════════════╗
echo  ║  [4] ИГРЫ И ГРАФИКА                                          ║
echo  ╚══════════════════════════════════════════════════════════════╝
echo.
echo   [1] Отключить Game Bar и DVR
echo   [2] Отключить визуальные эффекты
echo   [3] Ускорить меню и анимации
echo   [4] Очистить кэш NVIDIA и D3D
echo   [0] Назад
echo.
set /p c4=  Выбери: 

if "%c4%"=="1" goto g1
if "%c4%"=="2" goto g2
if "%c4%"=="3" goto g3
if "%c4%"=="4" goto g4
if "%c4%"=="0" goto menu
goto cat4

:g1
echo.
echo  [*] Отключение Game Bar и DVR...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v AllowGameDVR /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\GameBar" /v ShowStartupPanel /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Готово.
pause
goto cat4

:g2
echo.
echo  [*] Отключение визуальных эффектов...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ListviewAlphaSelect /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ListviewShadow /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Готово. Перезагрузка для вступления в силу.
pause
goto cat4

:g3
echo.
echo  [*] Ускорение меню и анимаций...
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f >nul 2>&1
reg add "HKCU\Control Panel\Desktop" /v DragFullWindows /t REG_SZ /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Готово.
pause
goto cat4

:g4
echo.
echo  [*] Очистка кэша NVIDIA и D3D...
del /f /s /q %localappdata%\NVIDIA\DXCache\*.* >nul 2>&1
del /f /s /q %localappdata%\NVIDIA\GLCache\*.* >nul 2>&1
del /f /s /q %localappdata%\D3DSCache\*.* >nul 2>&1
echo  [+] Готово.
pause
goto cat4

:: ============================================================
::  РАЗДЕЛ 5 - ОЧИСТКА И SSD (3 функции)
:: ============================================================
:cat5
cls
echo.
echo  ╔══════════════════════════════════════════════════════════════╗
echo  ║  [5] ОЧИСТКА И SSD                                          ║
echo  ╚══════════════════════════════════════════════════════════════╝
echo.
echo   [1] Очистить временные файлы и Prefetch
echo   [2] Очистить SoftwareDistribution\Download
echo   [3] Отключить гибернацию (hiberfil.sys)
echo   [4] Проверить TRIM (fsutil)
echo   [5] Отключить задачу дефрагментации
echo   [0] Назад
echo.
set /p c5=  Выбери: 

if "%c5%"=="1" goto cl1
if "%c5%"=="2" goto cl2
if "%c5%"=="3" goto cl3
if "%c5%"=="4" goto cl4
if "%c5%"=="5" goto cl5
if "%c5%"=="0" goto menu
goto cat5

:cl1
echo.
echo  [*] Очистка временных файлов...
del /f /s /q %temp%\*.* >nul 2>&1
del /f /s /q C:\Windows\Temp\*.* >nul 2>&1
del /f /s /q C:\Windows\Prefetch\*.* >nul 2>&1
del /f /s /q %localappdata%\Microsoft\Windows\INetCache\*.* >nul 2>&1
echo  [+] Готово.
pause
goto cat5

:cl2
echo.
echo  [*] Очистка SoftwareDistribution\Download...
del /f /s /q C:\Windows\SoftwareDistribution\Download\*.* >nul 2>&1
echo  [+] Готово.
pause
goto cat5

:cl3
echo.
echo  [*] Отключение гибернации...
powercfg -h off >nul 2>&1
echo  [+] Готово. hiberfil.sys удалён.
pause
goto cat5

:cl4
echo.
echo  [*] Проверка TRIM...
fsutil behavior query DisableDeleteNotify
echo.
pause
goto cat5

:cl5
echo.
echo  [*] Отключение задачи дефрагментации...
schtasks /Change /TN "\Microsoft\Windows\Defrag\ScheduledDefrag" /Disable >nul 2>&1
echo  [+] Готово.
pause
goto cat5

:: ============================================================
::  РАЗДЕЛ 6 - ИНТЕРФЕЙС (3 функции)
:: ============================================================
:cat6
cls
echo.
echo  ╔══════════════════════════════════════════════════════════════╗
echo  ║  [6] ИНТЕРФЕЙС И ЮЗАБИЛИТИ                                  ║
echo  ╚══════════════════════════════════════════════════════════════╝
echo.
echo   [1] Отключить автозапуск OneDrive
echo   [2] Отключить рекламу в Проводнике
echo   [3] Отключить недавние файлы
echo   [4] Отключить Cortana-панель
echo   [0] Назад
echo.
set /p c6=  Выбери: 

if "%c6%"=="1" goto u1
if "%c6%"=="2" goto u2
if "%c6%"=="3" goto u3
if "%c6%"=="4" goto u4
if "%c6%"=="0" goto menu
goto cat6

:u1
echo.
echo  [*] Отключение автозапуска OneDrive...
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v OneDrive /f >nul 2>&1
echo  [+] Готово.
pause
goto cat6

:u2
echo.
echo  [*] Отключение рекламы в Проводнике...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ShowSyncProviderNotifications /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Готово.
pause
goto cat6

:u3
echo.
echo  [*] Отключение недавних файлов...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer" /v ShowRecent /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer" /v ShowFrequent /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Готово.
pause
goto cat6

:u4
echo.
echo  [*] Отключение Cortana-панели...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v SearchboxTaskbarMode /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Готово.
pause
goto cat6

:: ============================================================
::  РАЗДЕЛ 7 - ПЛАНИРОВЩИК (3 функции)
:: ============================================================
:cat7
cls
echo.
echo  ╔══════════════════════════════════════════════════════════════╗
echo  ║  [7] ПЛАНИРОВЩИК ЗАДАЧ                                      ║
echo  ╚══════════════════════════════════════════════════════════════╝
echo.
echo   [1] Отключить задачи телеметрии
echo   [2] Отключить Superfetch-задачи
echo   [3] Отключить задачи WER
echo   [0] Назад
echo.
set /p c7=  Выбери: 

if "%c7%"=="1" goto p1
if "%c7%"=="2" goto p2
if "%c7%"=="3" goto p3
if "%c7%"=="0" goto menu
goto cat7

:p1
echo.
echo  [*] Отключение задач телеметрии...
schtasks /Change /TN "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Feedback\Siuf\DmClient" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Feedback\Siuf\DmClientOnScenarioDownload" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Windows Error Reporting\QueueReporting" /Disable >nul 2>&1
echo  [+] Готово.
pause
goto cat7

:p2
echo.
echo  [*] Отключение Superfetch-задач...
schtasks /Change /TN "\Microsoft\Windows\Sysmain\HybridDriveCachePrepopulate" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Sysmain\HybridDriveCacheRebalance" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Sysmain\ResPriStaticDbSync" /Disable >nul 2>&1
schtasks /Change /TN "\Microsoft\Windows\Sysmain\WsSwapAssessmentTask" /Disable >nul 2>&1
echo  [+] Готово.
pause
goto cat7

:p3
echo.
echo  [*] Отключение задач WER...
schtasks /Change /TN "\Microsoft\Windows\Windows Error Reporting\QueueReporting" /Disable >nul 2>&1
echo  [+] Готово.
pause
goto cat7

:: ============================================================
::  РАЗДЕЛ 8 - ПИТАНИЕ И USB (2 функции)
:: ============================================================
:cat8
cls
echo.
echo  ╔══════════════════════════════════════════════════════════════╗
echo  ║  [8] ПИТАНИЕ И USB (без планов питания)                     ║
echo  ╚══════════════════════════════════════════════════════════════╝
echo.
echo   [1] Отключить энергосбережение USB (DisableSelectiveSuspend)
echo   [2] Отключить быстрый запуск
echo   [0] Назад
echo.
set /p c8=  Выбери: 

if "%c8%"=="1" goto pw1
if "%c8%"=="2" goto pw2
if "%c8%"=="0" goto menu
goto cat8

:pw1
echo.
echo  [*] Отключение энергосбережения USB...
reg add "HKLM\SYSTEM\CurrentControlSet\Services\USB" /v DisableSelectiveSuspend /t REG_DWORD /d 1 /f >nul 2>&1
echo  [+] Готово.
pause
goto cat8

:pw2
echo.
echo  [*] Отключение быстрого запуска...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v HiberbootEnabled /t REG_DWORD /d 0 /f >nul 2>&1
echo  [+] Готово.
pause
goto cat8

:: ============================================================
::  РАЗДЕЛ 9 - ДИАГНОСТИКА (2 функции)
:: ============================================================
:cat9
cls
echo.
echo  ╔══════════════════════════════════════════════════════════════╗
echo  ║  [9] ДИАГНОСТИКА                                            ║
echo  ╚══════════════════════════════════════════════════════════════╝
echo.
echo   [1] Показать версию Windows
echo   [2] Показать список отключённых служб
echo   [0] Назад
echo.
set /p c9=  Выбери: 

if "%c9%"=="1" goto d1
if "%c9%"=="2" goto d2
if "%c9%"=="0" goto menu
goto cat9

:d1
echo.
echo  [*] Версия Windows:
ver
echo.
pause
goto cat9

:d2
echo.
echo  [*] Отключённые службы:
sc query state= inactive | findstr "SERVICE_NAME"
echo.
pause
goto cat9