<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Smart Resume Dashboard</title>
<style>
body{font-family:Arial;background:#eef3fb;margin:0}
header{background:#174a8b;color:white;padding:20px;text-align:center}
.container{text-align:center;margin:65px auto}
.card{background:white;max-width:450px;margin:auto;padding:35px;border-radius:12px}
a{display:inline-block;background:#174a8b;color:white;padding:12px 25px;text-decoration:none;border-radius:5px;margin:10px}
</style>
</head>
<body>
<header><h2>Smart Resume Dashboard</h2></header>
<div class="container">
<div class="card">
<h2>Welcome to Smart Resume!</h2>
<p>Analyze your resume and discover your career opportunities.</p>
<a href="analyzer.jsp">Analyze Resume</a>
<a href="HistoryServlet">My Analysis History</a>
</div>
<a href="LogoutServlet">Logout</a>
</div>
</body>
</html>
