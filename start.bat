@echo off
chcp 65001 >nul
title Norka — сервер
node "%~dp0norka.js"
pause
