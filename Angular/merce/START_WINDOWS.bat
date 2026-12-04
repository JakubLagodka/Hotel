@echo off
setlocal
cd /d "%~dp0"

echo ========================================
echo Angular Posts + NgRx - uruchamianie
echo ========================================
echo.

echo Wersja Node.js:
node --version
if errorlevel 1 (
  echo.
  echo BLAD: Node.js nie jest zainstalowany lub nie jest dostepny w PATH.
  echo Zainstaluj Node.js 20 LTS i uruchom ten plik ponownie.
  pause
  exit /b 1
)

echo.
echo Wersja npm:
npm --version
if errorlevel 1 (
  echo BLAD: npm nie jest dostepny.
  pause
  exit /b 1
)

echo.
if not exist node_modules (
  echo Instalowanie zaleznosci...
  call npm install
  if errorlevel 1 (
    echo.
    echo BLAD podczas npm install.
    echo Najczesciej pomaga Node.js 20 LTS oraz ponowne rozpakowanie projektu do nowego folderu.
    pause
    exit /b 1
  )
)

echo.
echo Uruchamianie aplikacji na http://localhost:4200 ...
call npm run serve
pause
