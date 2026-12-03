 
<%@ page import="java.util.*" %>

<%
List<Map<String, Object>> history =
    (List<Map<String, Object>>) request.getAttribute("history");
%>

<!DOCTYPE html>
<html>
<head>
<title>Analysis History</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f1f5f9;
    padding: 30px;
}

h2 {
    text-align: center;
    color: #1e3a8a;
}

.card {
    background: white;
    padding: 20px;
    margin: 15px auto;
    max-width: 650px;
    border-radius: 10px;
}

a {
    color: blue;
}
</style>
</head>

<body>

<h2>My Analysis History</h2>

<% if (history != null && !history.isEmpty()) {
    for (Map<String, Object> item : history) { %>

    <div class="card">

        <h3>Match Percentage:
            <%= item.get("percentage") %>%</h3>

        <p><b>Matched Skills:</b>
            <%= item.get("matched") %></p>

        <p><b>Missing Skills:</b>
            <%= item.get("missing") %></p>

        <p><b>Suggestions:</b>
            <%= item.get("suggestions") %></p>

    </div>

<%  }
} else { %>

    <p style="text-align:center;">
        No analysis history found.
    </p>

<% } %>

<center>
    <a href="dashboard.jsp">Back to Dashboard</a>
</center>

</body>
</html>
 
