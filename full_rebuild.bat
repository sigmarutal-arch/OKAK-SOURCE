@echo off
echo Deleting all intermediate files...
rmdir /s /q intermediates 2>nul
rmdir /s /q release 2>nul
rmdir /s /q .vs 2>nul
del /q *.pdb 2>nul
del /q *.ilk 2>nul

echo Creating directories...
mkdir intermediates 2>nul
mkdir release 2>nul

echo Building...
"C:\Program Files\Microsoft Visual Studio\2022\Professional\MSBuild\Current\Bin\MSBuild.exe" csgo-sdk.sln /t:Rebuild /p:Configuration=Release /p:Platform=x86 /m /v:minimal

if %ERRORLEVEL% EQU 0 (
    echo.
    echo BUILD SUCCESS
    echo Output: release\csgo-sdk.dll
) else (
    echo.
    echo BUILD FAILED with error %ERRORLEVEL%
)
