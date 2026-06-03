package com.controller;

import java.io.IOException;

import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.util.JdbcLoader;

/**
 * Servlet implementation class CartServlet
 */
@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public CartServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		PrintWriter out=response.getWriter();
		int mid=Integer.parseInt(request.getParameter("id"));
		int qt=Integer.parseInt(request.getParameter("quantity"));
		String name=request.getParameter("mname");
		float price= Float.parseFloat(request.getParameter("price"));
		String description=request.getParameter("description");
		String imgpath=request.getParameter("imgpath");
		out.println("The cart is is "+mid);
		out.println("<h1> Quantity ="+qt+"</h1>");
		out.println("<h1> Name ="+name+"</h1>");
		out.println("<h1> Price ="+price+"</h1>");
		out.println("<h1> Description ="+description+"</h1>");
		out.println("<img src='"+imgpath+"' height='300px' width='300px' />");
		
		try {
			Connection con=JdbcLoader.getConnection();
			String sql="insert into cart(mid,mname,quantity,imgpath,price,description) values(?,?,?,?,?,?)";
			PreparedStatement ps=con.prepareStatement(sql);
			ps.setInt(1,mid);
			ps.setString(2, name);
			ps.setInt(3,qt);
			ps.setString(4, imgpath);
			ps.setFloat(5, price);
			ps.setString(6, description);
			
			int res=ps.executeUpdate();
			if(res!=0)
			{
				
				out.println("<script>"
						+ "alert('The "+name+" successfully added to cart');"
						+ "window.location.href='cart.jsp';"
						+ "</script>");
				
			}else {
				out.println("<script>"
						+ "alert('The "+name+" Failed to  add');"
						+ "window.location.href='menu.jsp';"
						+ "</script>");
			}
			
		}catch (Exception e) {
			System.out.println(e);
		}
	}

}
