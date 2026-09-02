@echo off
setlocal
cd /d "%~dp0"

echo.
echo === Markdown_files: agent-skills uploaden naar GitHub (MonBoe007/Markdown_files) ===
echo.

rem --- Bron en doel ---
set "BRON=%USERPROFILE%\.agents\skills"
set "DOEL=%~dp0.agents\skills"

if not exist "%BRON%" (
    echo *** FOUT: bronmap niet gevonden: %BRON% ***
    pause
    exit /b 1
)
mkdir "%DOEL%" 2>nul

echo Kopieren van: %BRON%
echo Naar:          %DOEL%
echo (map _backups wordt overgeslagen)
echo.

rem --- Alles kopieren, nooit verwijderen (/E, geen /MIR) ---
robocopy "%BRON%" "%DOEL%" /E /XD _backups /NFL /NDL /NJH /NJS
set "ROBOCODE=%ERRORLEVEL%"
if %ROBOCODE% GEQ 8 (
    echo.
    echo *** FOUT tijdens kopieren - robocopy-code %ROBOCODE% ***
    pause
    exit /b 1
)

echo.
echo === Status (wijzigingen t.o.v. GitHub) ===
git status --short
echo.

rem --- Veiligheidscheck: geen verwijderingen toestaan ---
set "DELETIONS="
for /f "usebackq delims=" %%a in (`git status --porcelain ^| findstr /r /c:"^ D" /c:"^D "`) do set "DELETIONS=1"
if defined DELETIONS (
    echo.
    echo *** LET OP: er worden bestanden VERWIJDERD uit de repo: ***
    git status --short | findstr /r /c:"^ D" /c:"^D "
    echo.
    echo Dit script weigert verwijderingen te uploaden.
    echo Wil je ECHT doorgaan en alles uploaden? Typ "ja" om door te gaan.
    set /p CONFIRM="ja/NEE: "
    if not "%CONFIRM%"=="ja" (
        echo.
        echo Geannuleerd - niets geupload.
        pause
        exit /b 1
    )
)

rem --- Niets gewijzigd? Dan niks te doen ---
set "CHANGES="
for /f "usebackq delims=" %%a in (`git status --porcelain`) do set "CHANGES=1"
if not defined CHANGES (
    echo Niks gewijzigd - skills zijn al up-to-date op GitHub.
    pause
    exit /b 0
)

set "msg="
set /p msg="Bericht (ENTER = automatische datum/tijd): "
if not defined msg set "msg=Agent skills update %date% %time%"

git add -A
git commit -m "%msg%"
if errorlevel 1 (
    echo.
    echo *** Commit mislukt - niets gepusht. ***
    pause
    exit /b 1
)

echo.
echo Pushen naar GitHub...
git push origin main
if errorlevel 1 (
    echo.
    echo *** Push mislukt. ***
    pause
    exit /b 1
)

echo.
echo Klaar! Alles staat op GitHub.
pause
endlocal