<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Food Court - Login</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family: 'Segoe UI', sans-serif;
}

/* Background */
body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                url('https://images.unsplash.com/photo-1504674900247-0877df9cc836');
    background-size:cover;
    background-position:center;
}

/* Login Card */
.login-container{
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(12px);
    padding:40px;
    width:350px;
    border-radius:15px;
    box-shadow:0 8px 25px rgba(0,0,0,0.4);
    text-align:center;
    color:white;
}

/* Title */
.login-container h2{
    margin-bottom:25px;
    font-size:28px;
    color:#ffcc00;
}

/* Input Fields */
.input-group{
    margin-bottom:20px;
    text-align:left;
}

.input-group label{
    font-size:14px;
    margin-bottom:5px;
    display:block;
}

.input-group input{
    width:100%;
    padding:10px;
    border:none;
    border-radius:8px;
    outline:none;
    font-size:14px;
}

/* Buttons */
.btn{
    width:100%;
    padding:10px;
    margin-top:10px;
    border:none;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

.login-btn{
    background:#ffcc00;
    color:black;
    font-weight:bold;
}

.login-btn:hover{
    background:#ff9900;
}

.reset-btn{
    background:#e74c3c;
    color:white;
}

.reset-btn:hover{
    background:#c0392b;
}

/* Footer text */
.footer{
    margin-top:15px;
    font-size:13px;
    opacity:0.8;
}

</style>

</head>
<body>

<div class="login-container">
    <h2>🍽 Food Court Login</h2>
    
    <form action="LoginServlet" method="post">
        
        <div class="input-group">
            <label>Username</label>
            <input type="text" name="uname" required>
        </div>
        
        <div class="input-group">
            <label>Password</label>
            <input type="password" name="pass" required>
        </div>
        
        <button type="submit" class="btn login-btn">Login</button>
        <button type="reset" class="btn reset-btn">Cancel</button>
    </form>
    
    <div class="footer">
        Welcome to Food Court Management System
    </div>
</div>

</body>
</html>