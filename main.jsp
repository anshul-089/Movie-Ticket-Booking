<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>BookMyShow Clone</title>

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

/* Search */

.search-box{
text-align:center;
margin:20px;
}

.search-box input{
width:40%;
padding:10px;
font-size:16px;
}

/* Movies Section */

.movies{
display:flex;
flex-wrap:wrap;
justify-content:center;
gap:20px;
padding:20px;
}

/* Movie Card */

.movie-card{
background:white;
width:200px;
border-radius:8px;
overflow:hidden;
box-shadow:0px 2px 8px rgba(0,0,0,0.2);
text-align:center;
}

.movie-card img{
width:100%;
height:300px;
}

.movie-card h3{
margin:10px;
}

.movie-card p{
color:gray;
font-size:14px;
}

.movie-card button{
background:#d9232d;
color:white;
border:none;
padding:10px 20px;
margin:10px;
cursor:pointer;
border-radius:4px;
}

.movie-card button:hover{
background:#a31b23;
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
<a href="#">Movies</a>
<a href="#">Events</a>
<a href="#">Sports</a>
<a href="#">Login</a>
</div>
</div>

<!-- Search -->

<div class="search-box">
<input type="text" placeholder="Search for movies...">
</div>

<!-- Movies -->

<div class="movies">

<div class="movie-card">
<img src="https://m.media-amazon.com/images/I/81Q3-wGudPL._AC_UF1000,1000_QL80_.jpg">
<h3>Avengers</h3>
<p>Action / Sci-Fi</p>
<button>Book Now</button>
</div>

<div class="movie-card">
<img src="https://media5.bollywoodhungama.in/wp-content/uploads/2022/08/Pushpa2-1.jpg">
<h3>Pushpa 2</h3>
<p>Action / Drama</p>
<button>Book Now</button>
</div>

<div class="movie-card">
<img src="https://wallpapercave.com/wp/wp11435754.jpg">
<h3>KGF Chapter 2</h3>
<p>Action / Thriller</p>
<button>Book Now</button>
</div>

<div class="movie-card">
<img src="https://wallpapers.com/images/hd/r-r-r-movie-poster-gvh8r7rfpp7z5j5x.jpg">
<h3>RRR</h3>
<p>Action / Drama</p>
<button>Book Now</button>
</div>

</div>

<!-- Footer -->

<div class="footer">
<p>© 2026 BookMyShow Clone | Project for Learning</p>
</div>

</body>
</html>