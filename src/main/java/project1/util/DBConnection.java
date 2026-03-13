package project1.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL = "jdbc:postgresql://localhost:5432/school";
    private static final String USER = "postgres";
    private static final String PASSWORD = "123";

    // LOAD DRIVER ONCE
    static {
        try {
            Class.forName("org.postgresql.Driver");
            System.out.println("✅ PostgreSQL Driver Loaded Successfully");
        } catch (ClassNotFoundException e) {
            System.out.println("❌ PostgreSQL Driver NOT FOUND");
            e.printStackTrace();
        }
    }

    public static Connection getConnection() {
        try {
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (SQLException e) {
            System.out.println("❌ DATABASE CONNECTION FAILED");
            System.out.println("Reason: " + e.getMessage());
            e.printStackTrace();
            return null;
        }
    }
}
