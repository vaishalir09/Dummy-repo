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
    background:linear-gradient(135deg,#141e30,#243b55);
}

.container{
    width:420px;
    background:rgba(255,255,255,0.08);
    padding:40px;
    border-radius:20px;
    backdrop-filter:blur(15px);
    box-shadow:0 15px 40px rgba(0,0,0,0.5);
    text-align:center;
}

.welcome{
    font-size:22px;
    color:#fff;
    margin-bottom:20px;
}

.admin-name{
    color:#ffd700;
    font-weight:600;
}

.success-box{
    background:linear-gradient(135deg,#00b09b,#96c93d);
    padding:18px;
    border-radius:12px;
    color:#fff;
    font-size:15px;
    font-weight:500;
    margin-bottom:30px;
    box-shadow:0 10px 25px rgba(0,0,0,0.4);
    animation:pop 0.5s ease;
}

.success-box::before{
    content:"✔ ";
    font-weight:bold;
}

@keyframes pop{
    from{transform:scale(0.8); opacity:0;}
    to{transform:scale(1); opacity:1;}
}

a{
    display:block;
    text-decoration:none;
    margin:12px 0;
    padding:11px;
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
    box-shadow:0 10px 20px rgba(0,0,0,0.4);
}
</style>
</head>

<body>

<div class="container">

<%
AdminBean abean = (AdminBean) session.getAttribute("abean");
String data = (String) request.getAttribute("msg");
%>

<div class="welcome">
Hello <span class="admin-name"><%= abean.getA_fname() %></span>
</div>

<div class="success-box">
<%= data %>
</div>

<a href="AddProduct.html" class="add-btn">Add Products</a>
<a href="view1" class="view-btn">View Products</a>
<a href="logout" class="logout-btn">Logout</a>

</div>

</body>
</html>