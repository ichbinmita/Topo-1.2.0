@echo off
title Интерпретатор topo.exe

:start
cls
echo ========================================
echo    MINIIDE FOR TOPO LANGUAGE
echo ========================================
echo.

set /p filename="FILE NAME OR exit FOR EXIT: "

if "%filename%"=="exit" (
    echo.
    echo EXIT FROM PROGRAMS...
    timeout /t 2 /nobreak >nul
    exit /b
)

if "%filename%"=="" (
    echo.
    echo ERROR: WRITE FILE NAME!
    echo.
    pause
    goto start
)

echo.
echo START: topo.exe -f %filename%
echo ----------------------------------------
echo.

topo.exe -f %filename%

echo.
echo ----------------------------------------
echo PROGRAM.
echo.

pause
goto start