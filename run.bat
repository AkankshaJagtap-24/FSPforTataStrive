@echo off
setlocal
cd /d "%~dp0"

set OUT=out\production\Electiricity Billing System
set SRC=src

:: Prefer JARs in lib folder, then fallback to Downloads
set MYSQL_JAR=
set RS2XML_JAR=

if exist "lib\mysql-connector-java-8.0.28.jar" set MYSQL_JAR=lib\mysql-connector-java-8.0.28.jar
if exist "%USERPROFILE%\Downloads\mysql-connector-java-8.0.28.jar" if "%MYSQL_JAR%"=="" set MYSQL_JAR=%USERPROFILE%\Downloads\mysql-connector-java-8.0.28.jar

if exist "lib\rs2xml.jar" set RS2XML_JAR=lib\rs2xml.jar
if exist "%USERPROFILE%\Downloads\rs2xml.jar" if "%RS2XML_JAR%"=="" set RS2XML_JAR=%USERPROFILE%\Downloads\rs2xml.jar

if "%MYSQL_JAR%"=="" (
    echo ERROR: mysql-connector-java-8.0.28.jar not found.
    echo Put it in the "lib" folder or in your Downloads folder. See lib\README.txt
    pause
    exit /b 1
)
if "%RS2XML_JAR%"=="" (
    echo ERROR: rs2xml.jar not found.
    echo Put it in the "lib" folder or in your Downloads folder. See lib\README.txt
    pause
    exit /b 1
)

set CP=%OUT%;%MYSQL_JAR%;%RS2XML_JAR%;%SRC%
echo Starting Electricity Billing System...
java -cp "%CP%" electricity.billing.system.Splash
pause
