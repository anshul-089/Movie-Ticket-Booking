<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ticket Booked Successfully</title>

<style>

body{
    font-family: Arial;
    margin:0;
    padding:0;
    background:#f5f5f5;
}

/* Center success box */

.success-box{
    width:350px;
    background:rgba(255,255,255,0.9);
    padding:30px;
    margin:180px auto;
    border-radius:10px;
    text-align:center;
}

/* Success message */

h2{
    color:green;
}

p{
    font-size:18px;
}

/* Button */

button{
    width:95%;
    padding:10px;
    background:red;
    color:white;
    border:none;
    cursor:pointer;
    margin-top:15px;
}

button:hover{
    background:darkred;
}

</style>

</head>

<body>

<div class="success-box">

<h2>🎉 Congratulations!</h2>

<p>Your ticket has been booked successfully.</p>

<form action="welcome.jsp">
    <button type="submit">Back To Home</button>
</form>

</div>

</body>
</html>