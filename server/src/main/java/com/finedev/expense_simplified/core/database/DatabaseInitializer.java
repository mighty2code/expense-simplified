package com.finedev.expense_simplified.core.database;

import com.finedev.expense_simplified.core.config.*;

public class DatabaseInitializer {
    public static void init(EnvProperties env) {
        createDatabaseIfNotExists(env);
    }

    public static void createDatabaseIfNotExists(EnvProperties env) {
        String url = env.getRoot().getUrl();
        String username = env.getRoot().getUsername();
        String password = env.getRoot().getPassword();
        String dbName = env.getDbName();

        DatabaseHelper dbHelper = new DatabaseHelperImpl();
        dbHelper.createDatabaseIfNotExists(url, username, password, dbName);
    }
}
