@echo off
REM One-time: put this folder on GitHub.  Create an EMPTY repository on github.com first.
cd /d "%~dp0"
where git >nul 2>nul || (echo Git is not installed - get it from https://git-scm.com/download/win & pause & exit /b 1)
set /p URL=GitHub repository URL (e.g. https://github.com/OWNER/RFCascade.git): 
if "%URL%"=="" exit /b 1
python tools\configure.py --repo-url "%URL%" || (pause & exit /b 1)
if not exist ".git" git init -b main
git add -A
git commit -m "Initial commit - RF Cascade Analyzer"
git remote remove origin >nul 2>nul
git remote add origin %URL%
git push -u origin main
echo.
echo Done. The repository name was written to version.py (rebuild to bake it into the program, or set it in Settings).
pause
