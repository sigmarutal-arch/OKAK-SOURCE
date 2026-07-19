@echo off
echo ========================================
echo Building csgo-sdk (Release x86)
echo ========================================
echo.

REM Попытка найти MSBuild через vswhere
set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"

if exist "%VSWHERE%" (
    echo Searching for Visual Studio installation...
    for /f "usebackq tokens=*" %%i in (`"%VSWHERE%" -latest -requires Microsoft.Component.MSBuild -find MSBuild\**\Bin\MSBuild.exe`) do (
        set "MSBUILD=%%i"
    )
)

REM Если не нашли через vswhere, пробуем стандартные пути
if not defined MSBUILD (
    echo vswhere not found, trying standard paths...
    
    if exist "C:\Program Files\Microsoft Visual Studio\2022\Professional\MSBuild\Current\Bin\MSBuild.exe" (
        set "MSBUILD=C:\Program Files\Microsoft Visual Studio\2022\Professional\MSBuild\Current\Bin\MSBuild.exe"
    ) else if exist "%ProgramFiles(x86)%\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" (
        set "MSBUILD=%ProgramFiles(x86)%\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe"
    ) else if exist "%ProgramFiles(x86)%\Microsoft Visual Studio\2019\Community\MSBuild\Current\Bin\MSBuild.exe" (
        set "MSBUILD=%ProgramFiles(x86)%\Microsoft Visual Studio\2019\Community\MSBuild\Current\Bin\MSBuild.exe"
    ) else if exist "%ProgramFiles%\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" (
        set "MSBUILD=%ProgramFiles%\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe"
    ) else if exist "C:\Program Files\MSBuild\14.0\Bin\MSBuild.exe" (
        set "MSBUILD=C:\Program Files\MSBuild\14.0\Bin\MSBuild.exe"
    )
)

if not defined MSBUILD (
    echo ERROR: MSBuild not found!
    echo Please install Visual Studio with C++ build tools.
    pause
    exit /b 1
)

echo Found MSBuild: %MSBUILD%
echo.

REM Очистка предыдущей сборки
echo Cleaning previous build...
"%MSBUILD%" csgo-sdk.sln /t:Clean /p:Configuration=Release /p:Platform=x86 /v:minimal
echo.

REM Сборка проекта
echo Building project...
"%MSBUILD%" csgo-sdk.sln /t:Build /p:Configuration=Release /p:Platform=x86 /m /v:minimal

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo Build completed successfully!
    echo ========================================
    echo Output: release\csgo-sdk.dll
) else (
    echo.
    echo ========================================
    echo Build FAILED with error code %ERRORLEVEL%
    echo ========================================
)

echo.
pause
