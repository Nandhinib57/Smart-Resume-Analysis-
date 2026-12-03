package com.smartresume.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
        "jdbc:mysql://localhost:3306/smartresume";

    private static final String USER = "root";

    private static final String PASSWORD = "nandhini";

    public static Connection getConnection() throws Exception{
    	Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
