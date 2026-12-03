<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Resume Analysis Result</title>
<style>
body{font-family:Arial;background:#eaf1ff}
.container{background:white;max-width:550px;margin:45px auto;padding:30px;border-radius:12px}
h2{text-align:center;color:#174a8b}
.score{text-align:center;font-size:40px;color:#15945b;font-weight:bold}
a{display:inline-block;background:#174a8b;color:white;padding:12px;text-decoration:none;border-radius:5px;margin:5px}
</style>
</head>
<body>
<div class="container">
<h2>Resume Analysis Result</h2>
<div class="score">
<%= request.getAttribute("matchPercentage") != null ? request.getAttribute("matchPercentage") + "%" : "0%" %>
</div>
<h3>Matched Skills</h3>
<p><%= request.getAttribute("matchedSkills") != null ? request.getAttribute("matchedSkills") : "No results yet" %></p>
<h3>Missing Skills</h3>
<p><%= request.getAttribute("missingSkills") != null ? request.getAttribute("missingSkills") : "No results yet" %></p>
<h3>Improvement Suggestions</h3>
<p><%= request.getAttribute("suggestions") != null ? request.getAttribute("suggestions") : "Suggestions will appear after analysis" %></p>
<a href="analyzer.jsp">Analyze Again</a>
<a href="recommendation.jsp">Career Guidance</a>
</div>
</body>
</html>
 
