<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>LOGIN</title>

<style>

body{
font-family: Arial, Helvetica, sans-serif;
margin:0;
background:#f5f5f5;
}

/* Navbar */

.navbar{
background:#d9232d;
color:white;
padding:15px;
display:flex;
justify-content:space-between;
align-items:center;
}

.logo{
font-size:24px;
font-weight:bold;
}

.nav-links a{
color:white;
text-decoration:none;
margin-left:20px;
font-size:16px;
}


/* Footer */

.footer{
background:#222;
color:white;
text-align:center;
padding:15px;
margin-top:20px;
}


/* Login BOx */
.login-box{
    width:350px;
    background:rgba(255,255,255,0.9);
    padding:30px;
    margin:150px auto;
    border-radius:10px;
    text-align:center;
}

input{
    width:90%;
    padding:10px;
    margin:10px;
}

button{
    width:95%;
    padding:10px;
    background:red;
    color:white;
    border:none;
    cursor:pointer;
}

button:hover{
    background:darkred;
}

.error{
    color:red;
}


</style>

</head>

<body>

<!-- Navbar -->

<div class="navbar">
<div class="logo">BookShow</div>

<div class="nav-links">
<a href="welcome.jsp">Home</a>
<a href="#">Events</a>
<a href="#">Sports</a>
<a href="#">Login</a>
</div>
</div>

<!--   -->

<div class="login-box">

<h2>🎬 Movie Ticket Login</h2>

<form action="LoginServlet" method="post">

<input type="text" name="uname" placeholder="Username" required>

<br>

<input type="password" name="password" placeholder="Password" required>

 <br><br>

<button type="submit">Login</button>

<p>
Don't have account? <a href="signup.jsp">Register</a>
</p>

</form>

</div>


<!-- Footer -->

<div class="footer">
<p>© 2026 BookShow Clone | Project for Learning</p>
</div>

</body>
</html>