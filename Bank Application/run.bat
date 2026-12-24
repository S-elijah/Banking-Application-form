@echo off
setlocal EnableExtensions

rem Always compile into a fresh, unique TEMP directory, then run only those classes.
rem This script never deletes or writes the tracked bin/ classes or data/ database.
set "APP_DIR=%~dp0"
if not exist "%APP_DIR%src\launcher\Main.java" (
    echo ERROR: Cannot find src\launcher\Main.java beside this script.
    exit /b 2
)

if defined JAVA_HOME (
    set "JAVAC=%JAVA_HOME%\bin\javac.exe"
    set "JAVA=%JAVA_HOME%\bin\java.exe"
) else (
    set "JAVAC=javac"
    set "JAVA=java"
)
where javac >nul 2>nul
if not defined JAVA_HOME if errorlevel 1 (
    echo ERROR: A JDK with javac is required. Install a modern JDK and set JAVA_HOME or add it to PATH.
    exit /b 3
)
where java >nul 2>nul
if not defined JAVA_HOME if errorlevel 1 (
    echo ERROR: java was not found on PATH. Add the JDK bin folder or set JAVA_HOME.
    exit /b 3
)
if defined JAVA_HOME if not exist "%JAVAC%" (
    echo ERROR: javac was not found under JAVA_HOME: %JAVA_HOME%
    exit /b 3
)
if defined JAVA_HOME if not exist "%JAVA%" (
    echo ERROR: java was not found under JAVA_HOME: %JAVA_HOME%
    exit /b 3
)

:choose_build_dir
set "BUILD_DIR=%TEMP%\BankApplication-%RANDOM%-%RANDOM%"
if exist "%BUILD_DIR%" goto choose_build_dir
mkdir "%BUILD_DIR%\classes" >nul 2>nul
if errorlevel 1 (
    echo ERROR: Could not create isolated build folder under TEMP.
    exit /b 4
)
set "SOURCE_LIST=%BUILD_DIR%\sources.txt"
for /r "%APP_DIR%src" %%F in (*.java) do echo "%%F">>"%SOURCE_LIST%"
if not exist "%SOURCE_LIST%" (
    echo ERROR: Could not create source list.
    exit /b 4
)

pushd "%APP_DIR%" >nul
"%JAVAC%" --release 8 -encoding UTF-8 -cp "%APP_DIR%lib\*" -d "%BUILD_DIR%\classes" @"%SOURCE_LIST%"
set "BUILD_RESULT=%ERRORLEVEL%"
popd >nul
if not "%BUILD_RESULT%"=="0" (
    echo ERROR: Source compilation failed. Existing binaries and data were not changed.
    echo Isolated build output retained at: %BUILD_DIR%
    exit /b %BUILD_RESULT%
)

echo BUILD OK. Fresh classes: %BUILD_DIR%\classes
if /i "%~1"=="--build-only" exit /b 0

rem Run exclusively from this fresh output directory; never add bin/ to the classpath.
pushd "%APP_DIR%" >nul
"%JAVA%" -cp "%BUILD_DIR%\classes;%APP_DIR%lib\*" launcher.Main
set "RUN_RESULT=%ERRORLEVEL%"
popd >nul
exit /b %RUN_RESULT%
