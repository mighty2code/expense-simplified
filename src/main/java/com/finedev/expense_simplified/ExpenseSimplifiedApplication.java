package com.finedev.expense_simplified;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.ConfigurationPropertiesScan;
import com.finedev.expense_simplified.core.config.EnvLoader;
import com.finedev.expense_simplified.core.config.EnvProperties;
import com.finedev.expense_simplified.core.database.DatabaseInitializer;

@SpringBootApplication
@ConfigurationPropertiesScan
public class ExpenseSimplifiedApplication {

	public static void main(String[] args) {
		System.out.println("================ MAIN STARTED =================");
		EnvProperties envProperties = EnvLoader.loadProperties();
		System.out.println("================ ENV LOADED =================");
		DatabaseInitializer.init(envProperties);
		System.out.println("================ DATABASE INITIALIZED =================");
		SpringApplication.run(ExpenseSimplifiedApplication.class, args);
		System.out.println("================ SPRING STARTED =================");
	}
}
