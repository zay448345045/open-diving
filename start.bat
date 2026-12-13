@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8080
if not "%~1"=="" set PORT=%~1

where python >nul 2>nul
if %errorlevel%==0 (
  start "" "http://localhost:%PORT%/"
  python -m http.server %PORT%
  goto :eof
)

where py >nul 2>nul
if %errorlevel%==0 (
  start "" "http://localhost:%PORT%/"
  py -m http.server %PORT%
  goto :eof
)

where npx >nul 2>nul
if %errorlevel%==0 (
  start "" "http://localhost:%PORT%/"
  npx --yes http-server -p %PORT% .
  goto :eof
)

echo 未找到 Python 或 npx，请先安装 Python 后重试。
pause
