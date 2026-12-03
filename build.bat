@echo off
setlocal
cd /d "%~dp0"
where mvn >nul 2>nul
if errorlevel 1 (
  echo Maven wurde nicht gefunden. Installiere Maven 3.9+ und JDK 21.
  pause
  exit /b 1
)
echo Baue alle NeptunSystems-Module...
call mvn -B -ntp clean package
if errorlevel 1 (
  echo BUILD FEHLGESCHLAGEN. Siehe Fehlermeldung oben.
  pause
  exit /b 1
)
if exist dist rmdir /s /q dist
mkdir dist
for /r %%F in (target\*.jar) do copy /y "%%F" dist\ >nul
echo.
echo Fertig. JAR-Dateien liegen in: %~dp0dist
pause
