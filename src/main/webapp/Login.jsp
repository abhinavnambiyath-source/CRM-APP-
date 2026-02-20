<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
	/* Page background */
body {
    margin: 0;
    padding: 0;
    height: 100vh;
    background: #20B2AA;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: Arial, sans-serif;
}

/* Login box */
.login-container {
    background:#5F9EA0;
    padding: 30px 35px;
    width: 350px;
    border-radius: 10px;
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
    text-align: center;
}

/* Heading */
.login-container h2 {
    margin-bottom: 20px;
    color:#F5F5F5;
}

/* Input fields */
.login-container input {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 14px;
    outline: none;
}

.login-container input:focus {
    border-color: #D8BFD8;
}

/* Login button */
.login-container button {
    width: 100%;
    padding: 12px;
    background: #667eea;
    border: none;
    border-radius: 6px;
    color: white;
    font-size: 16px;
    cursor: pointer;
    margin-top: 10px;
    transition: background 0.3s;
}

.login-container button:hover {
    background: #5a67d8;
}

/* Forgot password text */
.login-container p {
    margin-top: 15px;
    font-size: 14px;
}

/* Link */
.login-container a {
    color: #667eea;
    text-decoration: none;
    font-weight: bold;
}

.login-container a:hover {
    text-decoration: underline;
}
	
</style>
</head>
<body>
<% String errorMessage=(String)request.getAttribute("error");
	if(errorMessage!=null){
		
%>
<h3 style="color:red"><%=errorMessage %></h3>
<%} %>
	<div class="login-container">
    <h2>Login Form</h2>
    <form action="Login" method="post">
      <input type="email" placeholder="Username" name="email" required>
      <input type="password" placeholder="Password" name="pass" required>
      <button type="submit">Login</button>
    </form>
    <p>Forgot your password? <a href="#">Click here</a></p>
  </div>
</body>
</html>