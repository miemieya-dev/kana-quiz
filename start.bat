@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
cd /d "%~dp0"
title 五十音 読み方チェック

rem ---------------------------------------------------------------
rem  五十音自测 · Windows 一键启动
rem  双击本文件即可。自动挑选可用端口，起本地服务并打开浏览器。
rem  关闭本窗口即停止服务（练习数据保存在浏览器里，不会丢）。
rem ---------------------------------------------------------------

set "PORT=8123"
set /a GUARD=0

:findport
netstat -ano | findstr /c:":%PORT% " | findstr /i "LISTENING" >nul
if not errorlevel 1 (
  set /a PORT+=1
  set /a GUARD+=1
  if !GUARD! lss 20 goto findport
)

echo.
echo   五十音 読み方チェック · 本地启动
echo   ------------------------------------

rem 优先 py 启动器，其次 python，再退到 node，都没有就直接开文件
py -3 -V >nul 2>nul
if not errorlevel 1 goto use_py

python -V >nul 2>nul
if not errorlevel 1 goto use_python

node -v >nul 2>nul
if not errorlevel 1 goto use_node

goto use_file

:use_py
echo   检测到 Python，2 秒后自动打开浏览器
start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 2; Start-Process 'http://localhost:%PORT%/'"
py -3 -m http.server %PORT%
goto done

:use_python
echo   检测到 Python，2 秒后自动打开浏览器
start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 2; Start-Process 'http://localhost:%PORT%/'"
python -m http.server %PORT%
goto done

:use_node
echo   检测到 Node
node server.js %PORT%
goto done

:use_file
echo   未检测到 Python 或 Node，直接用浏览器打开 index.html
echo   这种方式可以正常练习和统计，只是不能安装成桌面应用。
echo.
start "" "index.html"
pause
goto :eof

:done
echo.
echo   服务已停止，本窗口可以关闭。
pause