<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="com.util.JdbcLoader"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
Connection con = JdbcLoader.getConnection();
String sql = "SELECT * FROM foodmenu";
Statement st = con.createStatement();
ResultSet rs = st.executeQuery(sql);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Food Court - Menu</title>

<style>

/* Reset */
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

/* Page Title */
.title{
    text-align:center;
    margin:30px 0;
    font-size:32px;
    color:#333;
}

/* Menu Grid */
.menu-container{
    display:grid;
    grid-template-columns:repeat(auto-fit, minmax(250px,1fr));
    gap:25px;
    padding:20px 60px 60px 60px;
}

/* Card */
.card{
    background:white;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
    overflow:hidden;
    transition:0.3s;
}

.card:hover{
    transform:translateY(-8px);
}

.card img{
    width:100%;
    height:180px;
    object-fit:cover;
}

.card-body{
    padding:15px;
}

.card-body h3{
    margin-bottom:10px;
}

.price{
    color:#e67e22;
    font-weight:bold;
    margin-bottom:10px;
}

.desc{
    font-size:14px;
    color:#555;
    margin-bottom:15px;
}

/* Quantity Styling */
.quantity-box{
    display:flex;
    align-items:center;
    gap:10px;
    margin-bottom:15px;
}

.quantity-box button{
    width:30px;
    height:30px;
    border:none;
    background:#ffcc00;
    font-weight:bold;
    border-radius:6px;
    cursor:pointer;
    transition:0.3s;
}

.quantity-box button:hover{
    background:#ff9900;
}

.quant-value{
    min-width:25px;
    text-align:center;
    font-weight:bold;
}

/* Add to Cart Button */
.btn{
    width:100%;
    padding:10px;
    border:none;
    background:#ffcc00;
    color:black;
    font-weight:bold;
    border-radius:8px;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:#ff9900;
}

</style>
</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <h2>🍽 Food Court</h2>
    <div>
        <a href="home.jsp">Home</a>
        <a href="cart.jsp">Cart</a>
        <a href="logout.jsp">Logout</a>
    </div>
</div>

<div class="title">Our Delicious Menu</div>

<div class="menu-container">

<%
while(rs.next()){
    int id = rs.getInt("id");
%>

    <div class="card">
        <img src="<%=rs.getString("imgpath")%>">
        <div class="card-body">
            <h3><%=rs.getString("mname")%></h3>
            <div class="price">₹<%=rs.getFloat("price")%></div>
            <div class="desc"><%=rs.getString("description")%></div>

            <!-- Quantity -->
            <div class="quantity-box">
                <span>Quantity:</span>
                <button type="button" onclick="dec(<%=id%>)">-</button>
                <span id="quant_<%=id%>" class="quant-value">1</span>
                <button type="button" onclick="inc(<%=id%>)">+</button>
            </div>

            <!-- Form -->
            <form action="CartServlet" method="post">
                <input type="hidden" name="id" value="<%=id%>">
                <input type="hidden" name="quantity" id="input_<%=id%>" >
                <input type="hidden" name="imgpath" value="<%=rs.getString("imgpath")%>">
                <input type="hidden" name="mname" value="<%=rs.getString("mname")%>">
                <input type="hidden" name="price" value="<%=rs.getString("price")%>">
                <input type="hidden" name="description" value="<%=rs.getString("description")%>">
                <button class="btn" id="btn_<%=id%>">Add to Cart</button>
            </form>

        </div>
    </div>

<%
}
%>

</div>

<!-- JavaScript -->
<script>

function inc(id){
    let quantity = document.getElementById("quant_" + id);
    let input = document.getElementById("input_" + id);
    let btn = document.getElementById("btn_" + id);
	
    let qt = parseInt(quantity.innerText);
    qt++;
    quantity.innerText = qt;
    input.value = qt;
	
    if(qt > 0){
        btn.style.display = "block";
    }
}

function dec(id){
    let quantity = document.getElementById("quant_" + id);
    let input = document.getElementById("input_" + id);
    let btn = document.getElementById("btn_" + id);

    let qt = parseInt(quantity.innerText);
    qt--;

    if(qt <= 0){
        qt = 0;
        btn.style.display = "none";
        alert('Please Select at least one Quantity');
    }

    quantity.innerText = qt;
    input.value = qt;
}

</script>

</body>
</html>