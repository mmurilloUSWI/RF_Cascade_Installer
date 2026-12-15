@echo off
REM Commit everything and push:   git_push.bat "what I changed"
cd /d "%~dp0"
set MSG=%~1
if "%MSG%"=="" set /p MSG=Commit message: 
git add -A
git commit -m "%MSG%"
git push
pause
