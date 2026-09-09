package com.finedev.expense_simplified.core.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;
import org.springframework.boot.context.properties.ConfigurationProperties;

@Getter
@Setter
@Component
@ConfigurationProperties(prefix = "app")
public final class EnvProperties {

    @Value("${APP_NAME:expense_simplified}")
    private String name;

    @Value("${APP_DB_NAME:expense_simplified}")
    private String dbName;

    @Value("${APP_DB_HOST:localhost}")
    private String dbHost;

    @Value("${APP_DB_PORT:5432}")
    private int dbPort;

    private final Root root;

    public EnvProperties(Root root) {
        this.root = root;
    }

    @Getter
    @Setter
    @Component
    public static final class Root {

        @Value("${ROOT_USERNAME:postgres}")
        private String username;

        @Value("${ROOT_PASSWORD:}")
        private String password;

        @Value("${ROOT_DB_URL:jdbc:postgresql://localhost:5432/postgres}")
        private String url;
    }

}
