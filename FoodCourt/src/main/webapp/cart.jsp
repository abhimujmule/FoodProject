
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="com.util.JdbcLoader"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
Connection con = JdbcLoader.getConnection();
String sql = "SELECT * FROM cart";
Statement st = con.createStatement();
ResultSet rs = st.executeQuery(sql);

float grandTotal = 0;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Food Court - Cart</title>

<style>

/* Same CSS as menu page */
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI', sans-serif;
}

body{
    background:#f4f6f9;
}

/* Navbar */
.navbar{
    background:#222;
    padding:15px 50px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    color:white;
}

.navbar h2{
    color:#ffcc00;
}

.navbar a{
    color:white;
    text-decoration:none;
    margin-left:20px;
    transition:0.3s;
}

.navbar a:hover{
    color:#ffcc00;
}

/* Title */
.title{
    text-align:center;
    margin:30px 0;
    font-size:32px;
    color:#333;
}

/* Table Container */
.table-container{
    width:90%;
    margin:0 auto 50px auto;
    background:white;
    padding:20px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

/* Table */
table{
    width:100%;
    border-collapse:collapse;
    text-align:center;
}

th{
    background:#ffcc00;
    padding:12px;
}

td{
    padding:12px;
    border-bottom:1px solid #ddd;
}

tr:hover{
    background:#f1f1f1;
}

img{
    width:70px;
    height:60px;
    object-fit:cover;
    border-radius:8px;
}

/* Buttons */
.btn{
    padding:6px 12px;
    border:none;
    background:#ff4d4d;
    color:white;
    border-radius:6px;
    cursor:pointer;
}

.btn:hover{
    background:#cc0000;
}

/* Total Section */
.total{
    text-align:right;
    margin-top:20px;
    font-size:20px;
    font-weight:bold;
}

.checkout{
    margin-top:15px;
    padding:10px 20px;
    background:#28a745;
    color:white;
    border:none;
    border-radius:8px;
    cursor:pointer;
}

.checkout:hover{
    background:#218838;
}

</style>
</head>

<body>

<div class="navbar">
    <h2>🍽 Food Court</h2>
    <div>
        <a href="home.jsp">Home</a>
        <a href="menu.jsp">Menu</a>
        <a href="logout.jsp">Logout</a>
    </div>
</div>

<div class="title">Your Cart</div>

<div class="table-container">
<table>
<tr>
    <th>Image</th>
    <th>Name</th>
    <th>Description</th>
    <th>Price</th>
    <th>Quantity</th>
    <th>Total</th>
    <th>Action</th>
</tr>

<%
while(rs.next()){
    float price = rs.getFloat("price");
    int quantity = rs.getInt("quantity");
    float total = price * quantity;
    grandTotal += total;
%>

<tr>
    <td><img src="<%=rs.getString("imgpath")%>"></td>
    <td><%=rs.getString("mname")%></td>
    <td><%=rs.getString("description")%></td>
    <td>₹<%=price%></td>
    <td><%=quantity%></td>
    <td>₹<%=total%></td>
    <td>
        <form action="RemoveCartServlet" method="get">
            <input type="hidden" name="cartId" value="<%=rs.getInt("cartId")%>">
            <button class="btn">Remove</button>
        </form>
    </td>
</tr>

<%
}
%>

</table>

<div class="total">
    Grand Total: ₹<%=grandTotal%>
    <br>
    <form action="CheckoutServlet" method="post">
        <button class="checkout">Proceed to Checkout</button>
    </form>
</div>

</div>

</body>
</html>