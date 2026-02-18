package com.klu.carsales.db;

import java.sql.Connection;
import java.sql.DriverManager;

public class DB {
	
	static public Connection  con = null;
	
	public static Connection getCon() throws Exception{
		
		if (con == null) {
			Class.forName("com.mysql.cj.jdbc.Driver");
			String url = "jdbc:mysql://localhost:3306/carsale";
			con = DriverManager.getConnection(url,"root","admin1234");
		}
		return con;
	}
}
