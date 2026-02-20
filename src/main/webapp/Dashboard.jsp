<%@page import="com.crm.dto.User"%>
<%@page import="com.crm.controller.DashboardServlet"%>
<%@page import="java.util.List"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DashBoard</title>
<style >
/* Reset & Base Styling */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
}

body {
    background: linear-gradient(135deg, #1d2671, #c33764);
    min-height: 100vh;
    padding: 40px;
    color: #333;
}

/* Headings */
h1 {
    text-align: center;
    margin-bottom: 12px;
    color: #48D1CC;
    letter-spacing: 1px;
}
h2 {
    text-align: center;
    margin-bottom: 12px;
    color: #F5FFFA;
    letter-spacing: 1px;
}

h1:first-of-type {
    font-size: 32px;
    font-weight: 700;
    margin-bottom: 25px;
}

/* Dashboard Card */
table {
    width: 100%;
    max-width: 1100px;
    margin: 30px auto;
    border-collapse: collapse;
    background: #ffffff;
    border-radius: 14px;
    overflow: hidden;
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.25);
}

/* Table Header */
th {
    background: linear-gradient(135deg, #4facfe, #00f2fe);
    color: #ffffff;
    padding: 14px;
    text-transform: uppercase;
    font-size: 14px;
    letter-spacing: 0.5px;
}

/* Table Data */
td {
    padding: 14px;
    text-align: center;
    font-size: 15px;
    color: #444;
}

/* Zebra Striping */
tr:nth-child(even) {
    background-color: #f4f7fb;
}

/* Hover Effect */
tr:hover {
    background-color: #e8f0ff;
    transform: scale(1.01);
    transition: all 0.3s ease;
}


a {
    text-decoration: none;
    padding: 6px 14px;
    border-radius: 20px;
    font-size: 14px;
    font-weight: 600;
    transition: all 0.3s ease;
}

/* Edit Button */
a[href*="Edit"] {
    background-color: #38b000;
    color: white;
}

a[href*="Edit"]:hover {
    background-color: #2d8a00;
}

/* Delete Button */
a[href*="Delete"] {
    background-color: #e63946;
    color: white;
}

a[href*="Delete"]:hover {
    background-color: #b02a37;
}

/* Responsive Design */
@media (max-width: 768px) {
    body {
        padding: 20px;
    }

    table {
        font-size: 13px;
    }

    th, td {
        padding: 10px;
    }

    h1 {
        font-size: 22px;
    }
}

		
</style>
<%@ include file="Navbar.jsp" %>
 <%
 User user = (User) session.getAttribute("us");
 
 	if(user==null){
 		request.setAttribute("error","please Login First");
 		request.getRequestDispatcher("Login.jsp").forward(request, response);
 		return;// stop further execution of jsp
 	}
 %>
</head>
<body>

 <h1>
  Welcome
  <%=user.getUserName()%>
 </h1>
 <h2>This is your Dashboard</h2>
 <h2>This Is Your Home Page</h2>
 <h2>All The User Details</h2>
 <table Border="1">
  <tr>
   <th>ID</th>
   <th>NAME</th>
   <th>EMAIL</th>
   <th>ROLE</th>
   <th>ACTION</th>
   <th>Delete</th>
  </tr>

  <%
  
  List<User>l=(List<User>) request.getAttribute("userlist");
  for(User usr:l){
  %>

  <tr>
   <td><%= usr.getUserId() %></td>
   <td><%= usr.getUserName() %></td>
   <td><%= usr.getEmail() %></td>
   <td><%= usr.getRole() %></td>
   <td><a href="Edit?uid=<%=usr.getUserId() %>">Edit</a></td>
   <td><a href="Delete?uid=<%=usr.getUserId() %>">Delete</a></td>

  </tr>
  <%} %>
 </table>	
</body></html>