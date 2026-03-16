<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Sign-Up</title>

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

.register-box{
    width:420px;
    background:white;
    padding:25px;
    margin:60px auto;
    border-radius:10px;
}

h2{
    text-align:center;
}

input, textarea{
    width:100%;
    padding:8px;
    margin:8px 0;
}

button{
    width:100%;
    padding:10px;
    background:red;
    color:white;
    border:none;
    cursor:pointer;
}



/* Footer */

.footer{
background:#222;
color:white;
text-align:center;
padding:15px;
margin-top:20px;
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

<div class="register-box">

<h2>🎬 Movie Ticket Sign-Up</h2>

<form action="RegisterServlet" method="post">


<input type="text" name="uname" placeholder="Username" required>

<input type="password" name="password" placeholder="Password" required>

<input type="text" name="fname" placeholder="First Name" required>

<input type="text" name="lname" placeholder="Last Name" required>

<input type="email" name="mailid" placeholder="EMAil ID" required>

<input type="text" name="mobileno" placeholder="Mobile Number" required>

<input type="number" name="age" placeholder="Age" required>

<input type="text" name="Gender" placeholder="Gender" required>

<textarea name="address" rows="3" placeholder="Address"></textarea>

<button type="submit">Register</button>

<p style="text-align:center">
Already have account? <a href="login.jsp">Login</a>
</p>

</form>

</div>


<!-- Footer -->

<div class="footer">
<p>© 2026 BookMyShow Clone | Project for Learning</p>
</div>

</body>
</html>