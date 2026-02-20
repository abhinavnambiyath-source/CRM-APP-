<%@page import="com.crm.dto.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
	/* Global Reset */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", Roboto, Arial, sans-serif;
}

/* Page Background */
body {
    min-height: 100vh;
    background: linear-gradient(120deg, #667eea, #764ba2);
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Form Container */
form {
    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(12px);
    padding: 35px 40px;
    width: 420px;
    border-radius: 16px;
    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
    color: #fff;
}

/* Title */
h1 {
    position: absolute;
    top: 40px;
    color: #ffffff;
    font-size: 32px;
    letter-spacing: 1px;
    text-shadow: 0 3px 8px rgba(0,0,0,0.3);
}

/* Labels */
form label {
    display: block;
    margin-top: 18px;
    font-size: 14px;
    opacity: 0.9;
}

/* Inputs */
input[type="text"],
input[type="password"] {
    width: 100%;
    margin-top: 6px;
    padding: 12px 14px;
    border-radius: 10px;
    border: none;
    outline: none;
    font-size: 15px;
    background: rgba(255, 255, 255, 0.85);
    transition: all 0.3s ease;
}

/* Focus Effect */
input[type="text"]:focus,
input[type="password"]:focus {
    background: #ffffff;
    box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.6);
}

/* Submit Button */
input[type="submit"] {
    width: 100%;
    margin-top: 28px;
    padding: 14px;
    font-size: 16px;
    font-weight: bold;
    border-radius: 30px;
    border: none;
    cursor: pointer;
    background: #66CDAA;
    color: white;
    letter-spacing: 0.5px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

/* Button Hover */
input[type="submit"]:hover {
    transform: translateY(-2px);
    box-shadow: 0 12px 25px rgba(0, 0, 0, 0.35);
}

/* Hidden Input */
input[type="hidden"] {
    display: none;
}

/* Responsive */
@media (max-width: 480px) {
    form {
        width: 90%;
        padding: 28px;
    }

    h1 {
        font-size: 24px;
        top: 25px;
    }
}
	
	
</style>
</head>
<body>
<% User existingUser=(User)request.getAttribute("euser");%>
	<h1>Edit Form</h1> 
	<form action="Update" method="POST">
	
	<input type="hidden" name="uid" value="<%=existingUser.getUserId() %>"> <br>
	Enter UserName:<input type="text" name="uname" value="<%=existingUser.getUserName() %>"><br>
	Enter Email: <input type="text" name="email" value="<%=existingUser.getEmail()%>"><br>
	Enter Password: <input type="password" name="pass" value="<%= existingUser.getPassword() %>"><br>	
	Enter Role:<input type="text" name="role" value="<%= existingUser.getRole() %>"><br>
	
	
	<input type="submit" value="Update User">
	
	</form>
</body>
</html>