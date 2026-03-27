<%@page import="java.util.Iterator"%>
<%@page import="com.pack1.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Products</title>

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
    background:linear-gradient(135deg,#2c3e50,#4ca1af);
    padding:40px;
}

.container{
    max-width:900px;
    margin:auto;
    background:rgba(255,255,255,0.1);
    padding:30px;
    border-radius:20px;
    backdrop-filter:blur(12px);
    box-shadow:0 15px 35px rgba(0,0,0,0.3);
}

h1{
    text-align:center;
    color:#fff;
    margin-bottom:25px;
}

table{
    width:100%;
    border-collapse:collapse;
    background:rgba(255,255,255,0.9);
    border-radius:10px;
    overflow:hidden;
}

th{
    background:#2c3e50;
    color:#fff;
    padding:12px;
}

td{
    padding:10px;
    text-align:center;
}

tr:nth-child(even){
    background:#f2f2f2;
}

tr:hover{
    background:#dff6ff;
    transition:0.3s;
}

a{
    text-decoration:none;
    padding:6px 12px;
    border-radius:6px;
    font-size:13px;
    font-weight:600;
    color:#fff;
}

.edit-btn{
    background:linear-gradient(90deg,#36d1dc,#5b86e5);
}

.delete-btn{
    background:linear-gradient(90deg,#ff416c,#ff4b2b);
}

a:hover{
    opacity:0.85;
}
.message{
    text-align:center;
    color:#fff;
    font-size:18px;
}
</style>
</head>

<body>

<div class="container">

<%
AdminBean abean = (AdminBean) session.getAttribute("abean");
ArrayList<ProductBean> al = (ArrayList<ProductBean>)session.getAttribute("productList");
%>

<h1>
Hello <span style="color:#ffd700;"><%= abean.getA_fname() %></span> - Product Inventory
</h1>

<%
if(al == null || al.size() == 0){
%>
    <div class="message">
        Products are Not available in the Inventory
    </div>
<%
}else{
%>

<table>
<tr>
    <th>Code</th>
    <th>Name</th>
    <th>Company</th>
    <th>Price</th>
    <th>Quantity</th>
    <th>Action</th>
</tr>

<%
Iterator<ProductBean> i = al.iterator();
while(i.hasNext()){
    ProductBean pb = i.next();
%>
<tr>
    <td><%= pb.getP_code() %></td>
    <td><%= pb.getP_name() %></td>
    <td><%= pb.getP_pcompany() %></td>
    <td><%= pb.getP_price() %></td>
    <td><%= pb.getP_qty() %></td>
    <td>
        <a href="edit?pcode=<%= pb.getP_code() %>" class="edit-btn">Edit</a>
        <a href="delete?pcode=<%= pb.getP_code() %>" class="delete-btn">Delete</a>
    </td>
</tr>
<%
}
%>

</table>

<%
}
%>

</div>

</body>
</html>