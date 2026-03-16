<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Select Seats</title>

<style>

body{
    font-family: Arial;
    background:#f5f5f5;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.container{
    background:white;
    width:420px;
    padding:35px;
    border-radius:12px;
    box-shadow:0 4px 12px rgba(0,0,0,0.15);
    text-align:center;
}

h2{
    margin-bottom:25px;
}

.seat-numbers input{
    display:none;
}

.seat-numbers label{
    display:inline-block;
    margin:6px;
    padding:10px 15px;
    border-radius:50%;
    border:1px solid #ccc;
    cursor:pointer;
    font-weight:bold;
}

.seat-numbers input:checked + label{
    background:#e50914;
    color:white;
    border-color:#e50914;
}

.confirm-btn{
    margin-top:30px;
    background:#e50914;
    border:none;
    color:white;
    padding:12px 25px;
    border-radius:6px;
    font-size:16px;
    cursor:pointer;
    width:100%;
}

.confirm-btn:hover{
    background:#c40811;
}

</style>

</head>

<body>

<div class="container">

<h2>Select No of Seats You Want</h2>

<form action="SeatServlet" method="post">

<input type="hidden" name="uname" value="<%=request.getParameter("uname")%>">
<input type="hidden" name="movie_id" value="<%=request.getParameter("movie_id")%>">
<input type="hidden" name="theatre_id" value="<%=request.getParameter("theatre_id")%>">
<input type="hidden" name="show_id" value="<%=request.getParameter("show_id")%>">


<div class="seat-numbers">

<input type="radio" name="seatCount" id="s1" value="1" required>
<label for="s1">1</label>

<input type="radio" name="seatCount" id="s2" value="2" required>
<label for="s2">2</label>

<input type="radio" name="seatCount" id="s3" value="3" required>
<label for="s3">3</label>

<input type="radio" name="seatCount" id="s4" value="4" required>
<label for="s4">4</label>

<input type="radio" name="seatCount" id="s5" value="5" required>
<label for="s5">5</label>

<input type="radio" name="seatCount" id="s6" value="6" required>
<label for="s6">6</label>

<input type="radio" name="seatCount" id="s7" value="7" required>
<label for="s7">7</label>

<input type="radio" name="seatCount" id="s8" value="8" required>
<label for="s8">8</label>

<input type="radio" name="seatCount" id="s9" value="9" required>
<label for="s9">9</label>

<input type="radio" name="seatCount" id="s10" value="10" required>
<label for="s10">10</label>

</div>

<button type="submit" class="confirm-btn">Confirm Ticket</button>

</form>

</div>

</body>
</html>