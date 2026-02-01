# Download required JARs into lib folder
$ErrorActionPreference = "Stop"
$libDir = Join-Path $PSScriptRoot "lib"
if (-not (Test-Path $libDir)) { New-Item -ItemType Directory -Path $libDir | Out-Null }

$mysqlUrl = "https://repo1.maven.org/maven2/mysql/mysql-connector-java/8.0.28/mysql-connector-java-8.0.28.jar"
$rs2xmlUrl = "https://github.com/kenzo44/rs2xml.jar/raw/master/rs2xml.jar"

Write-Host "Downloading MySQL Connector JAR..."
try {
    Invoke-WebRequest -Uri $mysqlUrl -OutFile (Join-Path $libDir "mysql-connector-java-8.0.28.jar") -UseBasicParsing
    Write-Host "  OK: mysql-connector-java-8.0.28.jar"
} catch {
    Write-Host "  Failed: $_"
    exit 1
}

Write-Host "Downloading rs2xml JAR..."
try {
    Invoke-WebRequest -Uri $rs2xmlUrl -OutFile (Join-Path $libDir "rs2xml.jar") -UseBasicParsing
    Write-Host "  OK: rs2xml.jar"
} catch {
    Write-Host "  Failed: $_"
    exit 1
}

Write-Host ""
Write-Host "Done. You can now run: run.bat  or  .\run.ps1"
