package com.utility;

import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Iterator;

public class DBConnection {

	
	public static Connection getConnection() {
		Connection con = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con= DriverManager.getConnection("jdbc:mysql://localhost:3306/batch76","root","Hema@0605");
		}
		catch(Exception e){
			e.printStackTrace();
		}
		return con;
	}
}
