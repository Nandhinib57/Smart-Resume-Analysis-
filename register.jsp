<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Registration</title>
<style>
body{font-family:Arial;background:#eaf1ff}
.container{background:white;width:350px;margin:65px auto;padding:30px;border-radius:12px}
h2{text-align:center;color:#174a8b}
input{width:100%;padding:12px;margin:10px 0;box-sizing:border-box}
button{width:100%;padding:12px;background:#174a8b;color:white;border:0;cursor:pointer}
p{text-align:center}
</style>
</head>
<body>
<div class="container">
<h2>Create Account</h2>
<form action="RegisterServlet" method="post">
<input type="text" name="name" placeholder="Full Name" required>
<input type="email" name="email" placeholder="Email Address" required>
<input type="password" name="password" placeholder="Password" required>
<button type="submit">Register</button>
</form>
<p>Already registered? <a href="login.jsp">Login</a></p>
</div>
</body>
</html>
 
