package com.controller;

import java.io.IOException;

import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.util.JdbcLoader;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String uname=request.getParameter("uname");
		String pass=request.getParameter("pass");
		boolean match=false;
		PrintWriter out=response.getWriter();
		try {
		Connection con=JdbcLoader.getConnection();
		String sql="select *from regi";
		Statement st=con.createStatement();
		ResultSet rs=st.executeQuery(sql);
		while(rs.next())
		{
			if(uname.equals(rs.getString("uname")) &&pass.equals(rs.getString("pass")))
			{
				match=true;
			}
			
			
		}
		
		
		if(match)
		{
			HttpSession session=request.getSession(true);
			session.setAttribute("uname", uname);
			out.print("<script>"
					+ "alert('login successfull');"
					+ "window.location.href='home.jsp';"
					+ "</script>");
		}
		else {
			out.print("<script>"
					+ "alert('login Failed');"
					+ "window.location.href='login.jsp';"
					+ "</script>");
		}
		
		
		
		}
		catch (Exception e) {
			// TODO: handle exception
		}
		
	}

}
