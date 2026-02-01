-- Electricity Billing System - Database schema
-- Run this script in MySQL to create the bill_system database and all required tables.
-- Option 1: Double-click setup-database.bat (enter MySQL password when asked)
-- Option 2: In MySQL Workbench: File > Open SQL Script > schema.sql, then Execute (lightning icon)
-- Option 3: mysql -u root -p bill_system < schema.sql

CREATE DATABASE IF NOT EXISTS bill_system;
USE bill_system;

-- User/signup accounts (Login and Signup screens)
CREATE TABLE IF NOT EXISTS Signup (
    meter_no   VARCHAR(50),
    username   VARCHAR(100),
    name       VARCHAR(100),
    password   VARCHAR(100),
    usertype   VARCHAR(20),
    PRIMARY KEY (meter_no)
);

-- Customer details (New Customer, Customer Details, Update Information, etc.)
CREATE TABLE IF NOT EXISTS new_customer (
    name     VARCHAR(100),
    meter_no VARCHAR(50),
    address  VARCHAR(200),
    city     VARCHAR(100),
    state    VARCHAR(100),
    email    VARCHAR(100),
    phone_no VARCHAR(20),
    PRIMARY KEY (meter_no)
);

-- Meter information (meter info screen after new customer)
CREATE TABLE IF NOT EXISTS meter_info (
    meter_number   VARCHAR(50),
    meter_location VARCHAR(100),
    meter_type     VARCHAR(50),
    phase_code     VARCHAR(50),
    bill_type      VARCHAR(50),
    Days           VARCHAR(20),
    PRIMARY KEY (meter_number)
);

-- Tax/rates used for bill calculation (cost_per_unit, meter_rent, etc.)
CREATE TABLE IF NOT EXISTS tax (
    cost_per_unit   VARCHAR(20),
    meter_rent      VARCHAR(20),
    service_charge  VARCHAR(20),
    service_tax     VARCHAR(20),
    swacch_bharat   VARCHAR(20),
    fixed_tax       VARCHAR(20)
);

-- Bills (Calculate Bill, Pay Bill, Deposit Details, Bill Details)
CREATE TABLE IF NOT EXISTS bill (
    meter_no   VARCHAR(50),
    month      VARCHAR(20),
    unit       VARCHAR(20),
    total_bill VARCHAR(50),
    status     VARCHAR(20)
);

-- Insert one tax row so bill calculation works (adjust values as needed)
INSERT INTO tax (cost_per_unit, meter_rent, service_charge, service_tax, swacch_bharat, fixed_tax)
VALUES ('5', '50', '30', '10', '5', '20');

-- Optional: Insert a default Admin so you can log in without signing up first.
-- Remove or change username/password for production.
INSERT INTO Signup (meter_no, username, name, password, usertype)
VALUES ('admin', 'admin', 'Administrator', 'admin', 'Admin');
