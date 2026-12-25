@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Start-AvtoStoyanka.ps1"
if errorlevel 1 pause
