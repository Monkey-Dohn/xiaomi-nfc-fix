# NFC 修复模块 - 一键安装 / 卸载
#
# 用法（Windows PowerShell 或 CMD 均可，需 adb 在 PATH 里）：
#   install.bat            安装两个模块
#   install.bat uninstall  卸载两个模块
#   install.bat verify     只验证当前状态，不安装

@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul

set HERE=%~dp0
set MTA=%HERE%原始文件\nfc_mta_fix.zip
set WATCH=%HERE%原始文件\nfc_repair_watch.zip

if /i "%1"=="verify" goto VERIFY
if /i "%1"=="uninstall" goto UNINSTALL

echo ============================================
echo   NFC 修复模块安装
echo ============================================
echo.

:: 检查设备
adb get-state >nul 2>&1
if errorlevel 1 (
    echo [X] 没有检测到设备，请确认 USB 已连接且已授权调试
    exit /b 1
)

:: 检查 root
adb shell "su -c id" >nul 2>&1
if errorlevel 1 (
    echo [X] root 不可用
    exit /b 1
)
echo [OK] 设备已连接，root 可用
echo.

:: 推送
if not exist "%MTA%" (
    echo [X] 缺少文件: %MTA%
    exit /b 1
)
if not exist "%WATCH%" (
    echo [X] 缺少文件: %WATCH%
    exit /b 1
)

echo [1/4] 推送 nfc_mta_fix.zip ...
adb push "%MTA%" /sdcard/nfc_mta_fix.zip
if errorlevel 1 goto FAIL

echo [2/4] 推送 nfc_repair_watch.zip ...
adb push "%WATCH%" /sdcard/nfc_repair_watch.zip
if errorlevel 1 goto FAIL

echo [3/4] 安装 nfc_mta_fix ...
adb shell su -c "magisk --install-module /sdcard/nfc_mta_fix.zip"
if errorlevel 1 goto FAIL

echo [4/4] 安装 nfc_repair_watch ...
adb shell su -c "magisk --install-module /sdcard/nfc_repair_watch.zip"
if errorlevel 1 goto FAIL

echo.
echo ============================================
echo   安装完成，需要重启生效
echo ============================================
set /p REBOOT=现在重启? [Y/n]:
if /i "%REBOOT%"=="n" goto END
adb reboot
echo 已发送重启命令，等待设备回来...
adb wait-for-device
echo 设备已回来，请等待开机完成后运行: install.bat verify
goto END

:VERIFY
echo ============================================
echo   验证当前状态
echo ============================================
echo.
echo [1] 模块是否启用
adb shell su -c "ls -d /data/adb/modules/nfc_mta_fix /data/adb/modules/nfc_repair_watch 2>/dev/null"
echo.
echo [2] jar 是否覆盖（大小应一致）
adb shell su -c "ls -la /system_ext/framework/com.xiaomi.nfc.jar /data/adb/modules/nfc_mta_fix/system_ext/framework/com.xiaomi.nfc.jar"
echo.
echo [3] bind mount 是否挂上
adb shell su -c "mount | grep -i xiaomi.nfc"
echo.
echo [4] AbstractMethodError 计数（应为 0）
adb shell su -c "logcat -d | grep -c AbstractMethodError"
echo.
echo [5] 固件标志位（应为 0 或空）
adb shell getprop nfc.fw.dnld_force
echo.
echo [6] NFC 服务状态
adb shell su -c "dumpsys nfc | head -6"
echo.
for /f "tokens=*" %%i in ('adb shell su -c "cat /proc/$(pgrep -f vectord)/maps 2>/dev/null"') do echo %%i
echo.
echo ============================================
echo   手动测试：打开 NFC，看是否崩溃
echo ============================================
goto END

:UNINSTALL
echo ============================================
echo   卸载 NFC 修复模块
echo ============================================
adb shell su -c "touch /data/adb/modules/nfc_mta_fix/remove /data/adb/modules/nfc_repair_watch/remove"
echo [OK] 已标记为卸载，重启后生效
set /p REBOOT=现在重启? [Y/n]:
if /i "%REBOOT%"=="n" goto END
adb reboot
goto END

:FAIL
echo.
echo [X] 执行失败，请查看上面的错误信息
exit /b 1

:END
endlocal
