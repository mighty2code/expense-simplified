package com.finedev.expense_simplified.core.database;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

public class DatabaseHelperImpl implements DatabaseHelper {

    @Override
    public void createDatabaseIfNotExists(String rootUrl, String username, String password, String dbName) {
        try (Connection conn = DriverManager.getConnection(rootUrl, username, password)) {
            boolean exists;
            try (PreparedStatement ps = conn.prepareStatement("SELECT 1 FROM pg_database WHERE datname = ?")) {
                ps.setString(1, dbName);
                try (ResultSet rs = ps.executeQuery()) {
                    exists = rs.next();
                }
            }
            if (!exists) {
                System.out.print("Database '" + dbName + "' created successfully.");
                try (Statement stmt = conn.createStatement()) {
                    stmt.executeUpdate("CREATE DATABASE \"" + dbName + "\"");
                    System.out.println("Database '" + dbName + "' created successfully.");
                }
            }
        } catch (Exception e) {
            throw new RuntimeException("Could not create database: " + dbName, e);
        }
    }
}
