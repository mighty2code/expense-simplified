package com.finedev.expense_simplified.core.database;

public interface DatabaseHelper {
    void createDatabaseIfNotExists(String rootUrl, String username, String password, String dbName);
}