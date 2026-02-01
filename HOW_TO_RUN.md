# How to Run Electricity Billing System

## Quick start (JARs already in `lib`)

- **Double-click** `run.bat`, or  
- In PowerShell: `.\run.ps1`

## First-time setup (if you get "jar not found")

1. **Download JARs** (one-time):  
   In PowerShell, from the project folder run:
   ```powershell
   .\get-jars.ps1
   ```
   This puts `mysql-connector-java-8.0.28.jar` and `rs2xml.jar` in the `lib` folder.

2. **Run the app**:  
   Double-click `run.bat` or run `.\run.ps1`.

## Database

The app connects to MySQL:

- **URL:** `jdbc:mysql://localhost:3306/Bill_system`
- **User:** `root`
- **Password:** set in `src\electricity\billing\system\database.java`

Make sure:

1. MySQL is running.
2. Run the schema script **once** to create the database and tables:
   - In PowerShell: `Get-Content schema.sql | mysql -u root -p` (enter your MySQL password when prompted), or
   - In MySQL Workbench / command line: create database `Bill_system`, then run the contents of `schema.sql` in that database.
3. The username and password in `database.java` match your MySQL setup.

After running `schema.sql`, you can log in with **Admin** / **admin** / **admin** (username / password / type “Admin”), or use Signup to create another account.

## From IntelliJ IDEA

- Open the project, ensure the `lib` JARs (or the libraries in `.idea/libraries`) are on the module classpath.
- Set **Run Configuration** main class to: `electricity.billing.system.Splash`.
- Ensure **Working directory** includes `src` so resources under `icon/` are found.

## Fix applied

- Removed unused import `com.mysql.cj.log.Log` from `main_class.java` to avoid compile/IDE errors.
