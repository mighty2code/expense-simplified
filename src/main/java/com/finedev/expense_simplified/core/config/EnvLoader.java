package com.finedev.expense_simplified.core.config;

import java.io.File;
import java.nio.file.Files;
import java.util.List;
import java.util.Properties;

public class EnvLoader {
    public static EnvProperties loadProperties() {
        EnvProperties properties = new EnvProperties(new EnvProperties.Root());
        File envFile = new File(".env");
        if (envFile.exists()) {
            try {
                List<String> lines = Files.readAllLines(envFile.toPath());
                Properties props = new Properties();
                for (String line : lines) {
                    if (line.trim().isEmpty() || line.trim().startsWith("#"))
                        continue;
                    String[] parts = line.split("=", 2);
                    if (parts.length == 2) {
                        String key = parts[0].trim();
                        String value = parts[1].trim();
                        props.setProperty(key, value);
                        System.setProperty(key, value); // Expose to Spring Environment
                    }
                }

                properties.setName(props.getProperty("APP_NAME", "expense_simplified"));
                properties.setDbName(props.getProperty("APP_DB_NAME", "expense_simplified"));
                properties.setDbHost(props.getProperty("APP_DB_HOST", "localhost"));
                properties.setDbPort(Integer.parseInt(props.getProperty("APP_DB_PORT", "5432")));

                EnvProperties.Root root = properties.getRoot();
                root.setUsername(props.getProperty("ROOT_USERNAME", "postgres"));
                root.setPassword(props.getProperty("ROOT_PASSWORD", ""));
                root.setUrl(props.getProperty("ROOT_DB_URL", "jdbc:postgresql://localhost:5432/postgres"));
            } catch (Exception e) {
                throw new RuntimeException("Failed to load environment variables from .env file.", e);
            }
        } else {
            throw new RuntimeException(".env file not found. Please create .env file.");
        }
        return properties;
    }
}
