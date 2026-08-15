@echo off
REM RockGay Build Script
echo Building RockGay 2.0 (Super Gay)...
echo.

REM Set Java 21
set JAVA_HOME=C:\Program Files\Java\jdk-21.0.11

REM Stop any running gradle daemons
echo Stopping Gradle daemon...
call gradlew.bat --stop >nul 2>&1

REM Clean old build artifacts
echo Cleaning cache...
rmdir /s /q .gradle >nul 2>&1
rmdir /s /q build >nul 2>&1

echo.
echo Starting build with stable Loom version...
call gradlew.bat -v
call gradlew.bat clean build --stacktrace

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo BUILD SUCCESS!
    echo ========================================
    echo JAR file created at:
    echo build\libs\rockgay-2.0.jar
    echo.
) else (
    echo.
    echo ========================================
    echo BUILD FAILED
    echo ========================================
    echo Check the output above for errors
    echo.
)

pause
