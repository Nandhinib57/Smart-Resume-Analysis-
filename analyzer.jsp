<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Resume Analyzer</title>
<style>
body{font-family:Arial;background:#eaf1ff}
.container{background:white;max-width:550px;margin:40px auto;padding:30px;border-radius:12px}
h2{text-align:center;color:#174a8b}
input,textarea{width:100%;padding:12px;margin:12px 0;box-sizing:border-box}
textarea{height:180px}
button{width:100%;padding:13px;background:#174a8b;color:white;border:0;cursor:pointer}
</style>
</head>
<body>
<div class="container">
<h2>Resume Analyzer</h2>
<form action="AnalyzeServlet" method="post" enctype="multipart/form-data">
<label>Upload Resume (PDF)</label>
<input type="file" name="resume" accept=".pdf,application/pdf" required>
<label>Paste Job Description</label>
<textarea name="jobDescription" placeholder="Paste the job requirements here..." required></textarea>
<button type="submit">Analyze My Resume</button>
</form>
</div>
</body>
</html>
 
