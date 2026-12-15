@echo off
REM Get the latest source from GitHub
cd /d "%~dp0"
git pull --rebase
pause
