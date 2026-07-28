package com.util;


import java.sql.Connection;
import java.sql.DriverManager;

public class JdbcLoader {
	
	public static Connection getConnection()
	{
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			String url="jdbc:mysql://localhost:3306/foodcourt";
			String user="root";
			String pass="1234";
			Connection con=DriverManager.getConnection(url,user,pass);
			System.out.println("Connection successfull");
			return con;
			
			
			
		}catch (Exception e) {
		System.out.println(e);
		}
		
		
		return null;
	}

}
