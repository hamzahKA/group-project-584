package com.unihustle.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Central place that opens JDBC connections to the Derby (Java DB) network server.
 * Create the DB in NetBeans first: Services > Databases > Java DB > Create Database
 *   Name: unihustleDB   User: app   Password: app
 */
public class DBConnection {

    private static final String DRIVER = "org.apache.derby.jdbc.ClientDriver";
    private static final String URL    = "jdbc:derby://localhost:1527/unihustleDB";
    private static final String USER   = "app";
    private static final String PASS   = "app";

    static {
        try {
            Class.forName(DRIVER);
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError("Derby client driver not found. Add the 'Java DB Driver' library to the project. " + e);
        }
    }

    private DBConnection() { }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
