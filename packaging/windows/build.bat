@echo off
chcp 65001 >nul
setlocal

rem Всегда собираем из корня репозитория, чтобы dist\ и build\ были рядом.
cd /d "%~dp0..\.."

echo [1/2] PyInstaller: сборка dist\Calculator ...
pyinstaller --noconfirm --clean --distpath "%CD%\dist" --workpath "%CD%\build" packaging\windows\Calculator.spec
if errorlevel 1 goto :error

echo [2/2] Inno Setup: сборка установщика ...
set "ISCC=%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe"
if not exist "%ISCC%" set "ISCC=%ProgramFiles%\Inno Setup 6\ISCC.exe"
if not exist "%ISCC%" set "ISCC=iscc"
"%ISCC%" packaging\windows\installer.iss
if errorlevel 1 goto :error

echo.
echo Готово:
echo   dist\Calculator\Calculator.exe
echo   dist\installer\Calculator_Setup.exe
exit /b 0

:error
echo.
echo Сборка завершилась с ошибкой.
exit /b 1
