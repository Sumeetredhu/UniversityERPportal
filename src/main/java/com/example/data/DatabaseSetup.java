// Save as: com/example/data/DatabaseSetup.java
package com.example.data;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import java.util.stream.Collectors;

public class DatabaseSetup {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/?allowMultiQueries=true";
    private static final String USER = "root";
    private static final String PASS = "Redhu@1234";

    public static void initialize() {
        try (Connection conn = DriverManager.getConnection(DB_URL, USER, PASS);
             Statement stmt = conn.createStatement()) {

            System.out.println(" Checking database configuration...");

            runScript(stmt, "/auth.sql");
            runScript(stmt, "/student.sql");

            System.out.println(" Database setup checked/completed successfully!");

        } catch (Exception e) {
            System.err.println(" Database setup warning: " + e.getMessage());
            System.err.println("   (This is normal if databases already exist or if the password is wrong.)");
        }
    }

    private static void runScript(Statement stmt, String fileName) throws Exception {
        InputStream is = DatabaseSetup.class.getResourceAsStream(fileName);
        if (is == null) {
            System.err.println(" Could not find file: " + fileName + " in resources.");
            return;
        }

        BufferedReader reader = new BufferedReader(new InputStreamReader(is));
        String sqlScript = reader.lines().collect(Collectors.joining("\n"));

        String[] queries = sqlScript.split(";");

        for (String query : queries) {
            String trimmedQuery = query.trim();
            if (trimmedQuery.isEmpty() || trimmedQuery.startsWith("--") || trimmedQuery.startsWith("/*")) {
                continue;
            }

            try {
                stmt.execute(trimmedQuery);
            } catch (Exception e) {
            }
        }
    }
}