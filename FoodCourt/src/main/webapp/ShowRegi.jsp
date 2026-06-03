<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="com.util.JdbcLoader"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<table border="2" cellpadding="2">
<tr>
<th>RID</th>
<th>Username</th>
  <th>Password</th>
  <th>Action </th>
</tr>
<%
    Connection con=JdbcLoader.getConnection();
    String sql="select *from regi";
    Statement st=con.createStatement();
    ResultSet rs=st.executeQuery(sql);
    while(rs.next())
    {    
    %>
    <tr>
    <td><%=rs.getInt("rid") %> </td>
    <td><%=rs.getString("uname") %>  </td>
    <td><%=rs.getString("pass") %>  </td>
    <td>
    <button>Edit</button>
    <button>Delete</button>
    
    </td>
    
    
    
    </tr>
    
    
    
    
    <%} %>

</table>
</body>
</html>