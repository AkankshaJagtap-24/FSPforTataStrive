# Run Electricity Billing System
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$OUT = "out\production\Electiricity Billing System"
$SRC = "src"

# Prefer JARs in lib folder, then fallback to Downloads
$mysqlJar = $null
$rs2xmlJar = $null

if (Test-Path "lib\mysql-connector-java-8.0.28.jar") { $mysqlJar = "lib\mysql-connector-java-8.0.28.jar" }
elseif (Test-Path "$env:USERPROFILE\Downloads\mysql-connector-java-8.0.28.jar") { $mysqlJar = "$env:USERPROFILE\Downloads\mysql-connector-java-8.0.28.jar" }

if (Test-Path "lib\rs2xml.jar") { $rs2xmlJar = "lib\rs2xml.jar" }
elseif (Test-Path "$env:USERPROFILE\Downloads\rs2xml.jar") { $rs2xmlJar = "$env:USERPROFILE\Downloads\rs2xml.jar" }

if (-not $mysqlJar) {
    Write-Host "ERROR: mysql-connector-java-8.0.28.jar not found."
    Write-Host "Put it in the 'lib' folder or in your Downloads folder. See lib\README.txt"
    exit 1
}
if (-not $rs2xmlJar) {
    Write-Host "ERROR: rs2xml.jar not found."
    Write-Host "Put it in the 'lib' folder or in your Downloads folder. See lib\README.txt"
    exit 1
}

$CP = "$OUT;$mysqlJar;$rs2xmlJar;$SRC"
Write-Host "Starting Electricity Billing System..."
& java -cp $CP electricity.billing.system.Splash
