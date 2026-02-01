package electricity.billing.system;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class database {
    Connection connection;
    Statement statement;

    private static final String DB_URL = "jdbc:mysql://localhost:3306/bill_system";
    private static final String DB_URL_NO_DB = "jdbc:mysql://localhost:3306/";
    private static final String USER = "root";
    private static final String PASSWORD = "ASA#60kjk_@";

    public database() {
        try {
            connection = DriverManager.getConnection(DB_URL, USER, PASSWORD);
            statement = connection.createStatement();
            createTablesIfMissing();
            insertDefaultsIfMissing();
        } catch (SQLException e) {
            String msg = e.getMessage() != null ? e.getMessage() : "";
            if (msg.contains("Unknown database") || msg.contains("bill_system")) {
                try {
                    connection = DriverManager.getConnection(DB_URL_NO_DB, USER, PASSWORD);
                    statement = connection.createStatement();
                    statement.executeUpdate("CREATE DATABASE IF NOT EXISTS bill_system");
                    statement.execute("USE bill_system");
                    createTablesIfMissing();
                    insertDefaultsIfMissing();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                    statement = null;
                    connection = null;
                }
            } else {
                e.printStackTrace();
                statement = null;
                connection = null;
            }
        }
    }

    private void createTablesIfMissing() throws SQLException {
        statement.executeUpdate(
            "CREATE TABLE IF NOT EXISTS Signup (" +
            "meter_no VARCHAR(50), username VARCHAR(100), name VARCHAR(100), " +
            "password VARCHAR(100), usertype VARCHAR(20), PRIMARY KEY (meter_no))"
        );
        statement.executeUpdate(
            "CREATE TABLE IF NOT EXISTS new_customer (" +
            "name VARCHAR(100), meter_no VARCHAR(50), address VARCHAR(200), city VARCHAR(100), " +
            "state VARCHAR(100), email VARCHAR(100), phone_no VARCHAR(20), PRIMARY KEY (meter_no))"
        );
        statement.executeUpdate(
            "CREATE TABLE IF NOT EXISTS meter_info (" +
            "meter_number VARCHAR(50), meter_location VARCHAR(100), meter_type VARCHAR(50), " +
            "phase_code VARCHAR(50), bill_type VARCHAR(50), Days VARCHAR(20), PRIMARY KEY (meter_number))"
        );
        statement.executeUpdate(
            "CREATE TABLE IF NOT EXISTS tax (" +
            "cost_per_unit VARCHAR(20), meter_rent VARCHAR(20), service_charge VARCHAR(20), " +
            "service_tax VARCHAR(20), swacch_bharat VARCHAR(20), fixed_tax VARCHAR(20))"
        );
        statement.executeUpdate(
            "CREATE TABLE IF NOT EXISTS bill (" +
            "meter_no VARCHAR(50), month VARCHAR(20), unit VARCHAR(20), total_bill VARCHAR(50), status VARCHAR(20))"
        );
    }

    private void insertDefaultsIfMissing() throws SQLException {
        ResultSet rs = statement.executeQuery("SELECT COUNT(*) FROM tax");
        if (rs.next() && rs.getInt(1) == 0) {
            statement.executeUpdate(
                "INSERT INTO tax (cost_per_unit, meter_rent, service_charge, service_tax, swacch_bharat, fixed_tax) " +
                "VALUES ('5', '50', '30', '10', '5', '20')"
            );
        }
        rs.close();
        rs = statement.executeQuery("SELECT 1 FROM Signup WHERE meter_no = 'admin' LIMIT 1");
        if (!rs.next()) {
            statement.executeUpdate(
                "INSERT INTO Signup (meter_no, username, name, password, usertype) " +
                "VALUES ('admin', 'admin', 'Administrator', 'admin', 'Admin')"
            );
        }
        rs.close();
    }

    public boolean isDbConnected() {
        return statement != null;
    }
}
