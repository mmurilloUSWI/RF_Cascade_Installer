@echo off
REM Publish a new version:   release.bat 1.0.1
REM Bumps version.py, commits, tags v1.0.1 and pushes -> GitHub Actions builds + publishes RFCascade-Setup-1.0.1.exe
cd /d "%~dp0"
if "%~1"=="" (echo Usage: release.bat 1.0.1 & exit /b 1)
python tools\configure.py --version %~1 >nul
git add -A
git commit -m "Release %~1"
git tag v%~1
git push
git push origin v%~1
echo.
echo Pushed v%~1. When the GitHub Action finishes, the release (with the installer) appears under Releases and every
echo installed copy will offer the update.
pause
