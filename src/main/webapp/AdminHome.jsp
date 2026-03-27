<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#1f4037,#99f2c8);
}

.container{
    background:rgba(255,255,255,0.15);
    padding:45px 40px;
    width:380px;
    border-radius:20px;
    backdrop-filter:blur(15px);
    box-shadow:0 15px 35px rgba(0,0,0,0.3);
    text-align:center;
}

h1{
    color:#fff;
    margin-bottom:30px;
}

a{
    display:block;
    text-decoration:none;
    margin:15px 0;
    padding:12px;
    border-radius:10px;
    font-weight:600;
    color:#fff;
    transition:0.3s;
}

.add-btn{
    background:linear-gradient(90deg,#36d1dc,#5b86e5);
}

.view-btn{
    background:linear-gradient(90deg,#ff9966,#ff5e62);
}

.logout-btn{
    background:linear-gradient(90deg,#ff416c,#ff4b2b);
}

a:hover{
    transform:scale(1.07);
    box-shadow:0 10px 20px rgba(0,0,0,0.4);
}
.welcome-text{
    font-size:26px;
    font-weight:600;
    color:#ffffff;
    margin-bottom:30px;
}

.admin-name{
    background:linear-gradient(90deg,#ff512f,#dd2476);
    -webkit-background-clip:text;
    -webkit-text-fill-color:transparent;
    font-weight:700;
    letter-spacing:1px;
    text-shadow:0 5px 15px rgba(0,0,0,0.3);
}
</style>
</head>
<body> 
<center>
<h1 class="welcome-text">
<% 
AdminBean abean = (AdminBean) session.getAttribute("abean");
%>
Welcome <span class="admin-name"><%= abean.getA_fname() %></span>
</h1>
<a href="AddProduct.html" class="add-btn">Add Products</a>
<a href="view1" class="view-btn">View Product</a>
<a href="logout" class="logout-btn">Logout</a>
</center>

</body>
</html>