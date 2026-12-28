@echo off
setlocal enabledelayedexpansion

set "MARKER=THIS_IS_MY_AI_NVME.txt"
set "NVME_ROOT="

if exist "%~dp0%MARKER%" (
    for %%I in ("%~dp0.") do set "NVME_ROOT=%%~fI"
) else (
    for %%D in (C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
        if exist "%%D:\%MARKER%" (
            set "NVME_ROOT=%%D:"
            goto :found
        )
    )
)

:found
if not defined NVME_ROOT (
    echo [ERROR] Could not locate %MARKER% on this script directory or any drive root.
    exit /b 1
)

cd /d "%NVME_ROOT%" || exit /b 1

set "BIN_PATH=%NVME_ROOT%\my_ai\bin\my_ai_win.exe"
if not exist "%BIN_PATH%" (
    echo [ERROR] Binary not found: %BIN_PATH%
    exit /b 1
)

"%BIN_PATH%" %*
exit /b %errorlevel%
