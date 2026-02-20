<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet">
<style >
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, Helvetica, sans-serif;
}

body {
    background-color:#2F4F4F;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

form {
    background-color: #00CED1;
    padding: 25px 30px;
    width: 350px;
    border-radius: 8px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}

h1 {
    position: absolute;
    background-color:#00BFFF;
    top: 20px;
    left: 50%;
    transform: translateX(-50%);
    color: #333;
    align-items: center;
}


form input[type="text"],
form input[type="password"] {
    width: 100%;
    padding: 8px 10px;
    margin: 8px 0 15px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 14px;
}

form input[type="submit"] {
    width: 100%;
    padding: 10px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    cursor: pointer;
}

form input[type="submit"]:hover {
    background-color: #0056b3;
}

</style>
<%@ include file="Navbar.jsp" %>
</head>
<body>
	<h1>Register Form</h1> 
	<form action="Register" method="POST">
	
	Enter UserId: <input type="text" name="uid"><br>
	Enter UserName:<input type="text" name="uname"><br>
	Enter Email: <input type="text" name="email"><br>
	Enter Password: <input type="password" name="pass"><br>	 
	
	
	<input type="submit" value="Register">
	
	</form>
</body>
</html>