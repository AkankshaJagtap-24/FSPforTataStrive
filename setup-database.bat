@echo off
echo Creating bill_system database and tables...
echo You will be asked for your MySQL root password.
echo.
mysql -u root -p < schema.sql
if %ERRORLEVEL% equ 0 (
    echo.
    echo Done. You can now run the app and log in with Admin / admin / admin.
) else (
    echo.
    echo If "mysql" is not found, add MySQL bin folder to PATH, or run schema.sql in MySQL Workbench:
    echo   File -^> Open SQL Script -^> schema.sql -^> Execute (lightning icon)
)
pause
