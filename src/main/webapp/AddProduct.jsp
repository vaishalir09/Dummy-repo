<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<style>
body{
    margin:0;
    padding:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg,#1d2671,#c33764);
}

/* Main Card */
.card{
    background:white;
    width:400px;
    padding:40px;
    border-radius:20px;
    text-align:center;
    box-shadow:0 20px 40px rgba(0,0,0,0.3);
    animation:fadeIn 0.8s ease-in-out;
}

/* Success Message */
.success-msg{
    background:#e6fffa;
    color:#065f46;
    padding:12px;
    border-radius:10px;
    margin-bottom:20px;
    font-weight:bold;
    border-left:5px solid #10b981;
}

/* Welcome Text */
.welcome{
    font-size:22px;
    font-weight:bold;
    color:#1d2671;
    margin-bottom:20px;
}

/* Buttons */
.btn{
    display:block;
    text-decoration:none;
    margin:12px 0;
    padding:12px;
    border-radius:30px;
    font-weight:bold;
    transition:0.3s;
    color:white;
}

.add{ background:linear-gradient(45deg,#36d1dc,#5b86e5); }
.view{ background:linear-gradient(45deg,#ff9966,#ff5e62); }
.logout{ background:linear-gradient(45deg,#ff416c,#ff4b2b); }

.btn:hover{
    transform:scale(1.05);
    box-shadow:0 10px 20px rgba(0,0,0,0.2);
}

/* Animation */
@keyframes fadeIn{
    from{opacity:0; transform:translateY(-20px);}
    to{opacity:1; transform:translateY(0);}
}
</style>
</head>

<body>

<%
 AdminBean abean = (AdminBean) session.getAttribute("abean");
 String data = (String) request.getAttribute("msg");
%>

<div class="card">

    <div class="success-msg">
        ✅ <%= data %>
    </div>

    <div class="welcome">
        Welcome Mr. <%= abean.getA_fname() %>
    </div>

    <a href="AddProduct.html" class="btn add">➕ Add Products</a>
    <a href="view1" class="btn view">📦 View Products</a>
    <a href="logout" class="btn logout">🚪 Logout</a>

</div>

</body>
</html>