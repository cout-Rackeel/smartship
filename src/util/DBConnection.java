package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;


public class DBConnection {
	private static final String URL = "jdbc:mysql://localhost:3306/smartship_db";
	private static final String USER = "rackeel";
	private static final String PASSWORD = "password";
	
	public static Connection getConnection() throws SQLException {
		
      Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
      
      if(conn == null) {
    	  System.out.println("Error creating a connection");
    	  return null;
      }
      
      return conn;
      
    }

}
