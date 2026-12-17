@echo off
title ETS2 Triple Screen
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0triple-screen.ps1" -Then "%~1" || pause
