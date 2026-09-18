@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%~dp0"
node tools\build-linen-preview.mjs
if errorlevel 1 goto :failed
echo Open http://127.0.0.1:8792/linen.html?linen=1
node server\linen-server.cjs
pause
exit /b
:failed
echo Cloth preview could not be built. See the error above.
pause
exit /b 1
