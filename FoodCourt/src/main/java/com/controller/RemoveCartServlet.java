package com.controller;

import java.io.IOException;

import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.util.JdbcLoader;

/**
 * Servlet implementation class RemoveCartServlet
 */
@WebServlet("/RemoveCartServlet")
public class RemoveCartServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RemoveCartServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		PrintWriter out=response.getWriter();
		
		String cid=request.getParameter("cartId");
		out.println(cid);
		
		try {
			Connection con=JdbcLoader.getConnection();
			String sql="delete from cart where cartId="+cid;
			Statement st=con.createStatement();
			int res=st.executeUpdate(sql);
			if(res!=0)
			{
				
				out.println("<script>"
						+ "alert('Product Removed successfully from cart');"
						+ "window.location.href='cart.jsp';"
						+ "</script>");
				
			}else {
				out.println("<script>"
						+ "alert('Product Removal Failed...');"
						+ "window.location.href='menu.jsp';"
						+ "</script>");
			}
		}
		catch (Exception e) {
		System.out.println(e);	
		}
	
	
	}

}
