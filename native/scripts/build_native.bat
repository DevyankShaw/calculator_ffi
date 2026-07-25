@echo off
setlocal enabledelayedexpansion

set SCRIPT_DIR=%~dp0
set NATIVE_DIR=%SCRIPT_DIR%..
set SRC_FILE=%NATIVE_DIR%\src\calculator.c
set INC_DIR=%NATIVE_DIR%\include
set BUILD_DIR=%NATIVE_DIR%\build\windows
set OUT_FILE=%BUILD_DIR%\calculator.dll

echo === Building Calculator Native Library (Windows) ===

if not exist "%BUILD_DIR%" mkdir "%BUILD_DIR%"

clang -shared -fvisibility=hidden -I"%INC_DIR%" -o "%OUT_FILE%" "%SRC_FILE%"

if %ERRORLEVEL% equ 0 (
    echo Successfully built: %OUT_FILE%
) else (
    echo Build failed with error level %ERRORLEVEL%
    exit /b %ERRORLEVEL%
)
