<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Message</title>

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
    background:linear-gradient(135deg,#42275a,#734b6d);
}

.container{
    background:rgba(255,255,255,0.15);
    padding:40px;
    width:400px;
    border-radius:20px;
    backdrop-filter:blur(15px);
    box-shadow:0 15px 35px rgba(0,0,0,0.4);
    text-align:center;
}

h2{
    color:#fff;
    margin-bottom:20px;
}

.admin-name{
    color:#ffd700;
    font-weight:600;
}

.message-box{
    background:rgba(0,255,127,0.2);
    border:1px solid #00ff99;
    padding:15px;
    border-radius:10px;
    color:#fff;
    margin-bottom:25px;
    font-size:14px;
}

a{
    display:block;
    text-decoration:none;
    margin:12px 0;
    padding:10px;
    border-radius:8px;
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
    transform:scale(1.06);
    box-shadow:0 8px 18px rgba(0,0,0,0.4);
}
.success-box{
    background:linear-gradient(135deg,#00b09b,#96c93d);
    padding:18px;
    border-radius:12px;
    color:#fff;
    font-size:15px;
    font-weight:500;
    margin-bottom:25px;
    box-shadow:0 10px 25px rgba(0,0,0,0.3);
    animation:pop 0.6s ease;
    position:relative;
}

.success-box::before{
    content:"✔";
    font-size:20px;
    font-weight:bold;
    margin-right:8px;
}

@keyframes pop{
    0%{transform:scale(0.8); opacity:0;}
    100%{transform:scale(1); opacity:1;}
}
</style>
</head>

<body>

<div class="container">

<%
AdminBean abean = (AdminBean)session.getAttribute("abean");
String data = (String)request.getAttribute("msg");
%>

<h2>
Hello <span class="admin-name"><%= abean.getA_fname() %></span>
</h2>

<div class="success-box">
    <%= data %>
</div>

<a href="AddProduct.html" class="add-btn">Add Products</a>
<a href="view1" class="view-btn">View Product</a>
<a href="logout" class="logout-btn">Logout</a>

</div>

</body>
</html>