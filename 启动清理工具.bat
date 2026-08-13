@echo off
chcp 65001 >nul 2>&1
:: 启动器 v2.2.0
setlocal
:: 以隐藏窗口方式启动 PowerShell GUI, 避免弹出控制台
:: 若启动失败 (如 .NET WinForms 缺失 / 执行策略被组策略强制), 则回退到可见窗口重跑, 让错误可见
powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0Windows_Cleaner_GUI.ps1"
if errorlevel 1 (
    echo [错误] PowerShell GUI 以隐藏方式启动失败 (退出码 %errorlevel%)。
    echo 正在以可见窗口重试, 以便查看具体错误...
    echo.
    pause
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Windows_Cleaner_GUI.ps1"
)
endlocal
