<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
session=request.getSession(false);
if(session==null || session.getAttribute("uname") == null)
{
	response.sendRedirect("login.jsp");
}
%>
<!DOCTYPE html> 
<html>
<head>
<meta charset="UTF-8">
<title>Food Court - Home</title>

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

/* Navbar (Same as Menu) */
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

/* Hero Section */
.hero{
    height:80vh;
    background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                url('images/food-bg.jpg') center/cover no-repeat;
    display:flex;
    justify-content:center;
    align-items:center;
    text-align:center;
    color:white;
}

.hero-content h1{
    font-size:48px;
    margin-bottom:15px;
}

.hero-content p{
    font-size:20px;
    margin-bottom:25px;
}

/* Button */
.btn{
    background:#ffcc00;
    padding:12px 25px;
    color:black;
    text-decoration:none;
    border-radius:8px;
    font-weight:bold;
    transition:0.3s;
}

.btn:hover{
    background:#ff9900;
}

/* Features Section */
.features{
    padding:60px 60px;
    text-align:center;
}

.features h2{
    font-size:32px;
    margin-bottom:40px;
    color:#333;
}

.card-container{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:25px;
}

/* Cards */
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

.card-body p{
    font-size:14px;
    color:#555;
    margin-bottom:10px;
}

.price{
    color:#ffcc00;
    font-weight:bold;
}

/* Footer */
footer{
    background:#222;
    color:white;
    text-align:center;
    padding:15px;
}

/* Responsive */
@media(max-width:768px){
    .navbar{
        flex-direction:column;
    }
}

</style>
</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <h2>🍽 Food Court</h2>
    <div>
        <a href="home.jsp">Home</a>
        <a href="menu.jsp">Menu</a>
        <a href="about.jsp">About</a>
        <a href="contact.jsp">Contact</a>
        <a href="logout.jsp">Logout</a>
    </div>
</div>

<!-- Hero Section -->
<section class="hero">
    <div class="hero-content">
        <h1>Welcome to Food Court</h1>
        <p>Delicious Food Delivered Fresh & Fast</p>
        <a href="menu.jsp" class="btn">Explore Menu</a>
    </div>
</section>

<!-- Featured Section -->
<section class="features">
    <h2>Our Special Dishes</h2>

    <div class="card-container">

        <div class="card">
            <img src="images/burger.jpg">
            <div class="card-body">
                <h3>Cheese Burger</h3>
                <p>Loaded with cheese and fresh veggies.</p>
                <div class="price">₹149</div>
            </div>
        </div>

        <div class="card">
            <img src="images/pizza.jpg">
            <div class="card-body">
                <h3>Italian Pizza</h3>
                <p>Hot & crispy with extra toppings.</p>
                <div class="price">₹299</div>
            </div>
        </div>

        <div class="card">
            <img src="images/pasta.jpg">
            <div class="card-body">
                <h3>White Sauce Pasta</h3>
                <p>Creamy & delicious taste.</p>
                <div class="price">₹199</div>
            </div>
        </div>

    </div>
</section>

<footer>
    <p>© 2026 FoodCourt | All Rights Reserved</p>
</footer>

</body>
</html>