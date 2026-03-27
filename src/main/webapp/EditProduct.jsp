<%@page import="com.pack1.AdminBean"%>
<%@page import="com.pack1.ProductBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Product</title>

<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
}

.container{
    width:400px;
    background:rgba(255,255,255,0.1);
    padding:35px;
    border-radius:18px;
    backdrop-filter:blur(15px);
    box-shadow:0 15px 35px rgba(0,0,0,0.4);
    text-align:center;
}

h2{
    color:#fff;
    margin-bottom:15px;
}

.badge{
    display:inline-block;
    background:linear-gradient(90deg,#ff9966,#ff5e62);
    color:#fff;
    padding:6px 12px;
    border-radius:20px;
    font-size:13px;
    margin-bottom:20px;
}

input[type="text"]{
    width:100%;
    padding:10px;
    margin:12px 0;
    border:none;
    border-radius:8px;
    outline:none;
    background:rgba(255,255,255,0.2);
    color:#fff;
    transition:0.3s;
}

input[type="text"]:focus{
    background:rgba(255,255,255,0.5);
    color:#000;
    transform:scale(1.03);
}

input[type="submit"]{
    width:100%;
    padding:12px;
    margin-top:15px;
    border:none;
    border-radius:8px;
    background:linear-gradient(90deg,#00c6ff,#0072ff);
    color:#fff;
    font-size:15px;
    font-weight:600;
    cursor:pointer;
    transition:0.3s;
}

input[type="submit"]:hover{
    transform:scale(1.07);
    box-shadow:0 10px 20px rgba(0,0,0,0.4);
}

.note{
    color:#ccc;
    font-size:13px;
    margin-bottom:15px;
}
</style>
</head>

<body>

<div class="container">

<%
AdminBean abean = (AdminBean) session.getAttribute("abean");
ProductBean pb = (ProductBean) request.getAttribute("p_bean");
%>

<h2>Hello <span style="color:#ffd700;"><%= abean.getA_fname() %></span></h2>

<div class="note">Update the details below</div>

<div class="badge">
Product Code: <%= pb.getP_code() %>
</div>

<form action="update" method="post">

<input type="text" name="pprice" value="<%= pb.getP_price() %>" required placeholder="Product Price">

<input type="text" name="pqty" value="<%= pb.getP_qty() %>" required placeholder="Product Quantity">

<input type="hidden" name="pcode" value="<%= pb.getP_code() %>">

<input type="submit" value="Update Product">

</form>

</div>

</body>
</html>