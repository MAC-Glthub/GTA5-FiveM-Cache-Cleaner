
@echo off
setlocal
title FiveM Cache Cleaner

set "base=%LocalAppData%\FiveM\FiveM.app"

if not exist "%base%\" (
    echo FiveM installation not found.
    pause
    exit /b 1
)

echo Please close FiveM before continuing.
pause

for %%D in (
    "data\cache"
    "data\server-cache"
    "data\server-cache-priv"
    "crashes"
    "logs"
) do (
    if exist "%base%\%%~D\" (
        rd /s /q "%base%\%%~D"
        if exist "%base%\%%~D\" (
            echo [FAILED] %%~D
        ) else (
            echo [SUCCESS] %%~D
        )
    ) else (
        echo [SKIPPED] %%~D
    )
)

echo.
echo Cleanup finished. Check results above.
pause
endlocal
