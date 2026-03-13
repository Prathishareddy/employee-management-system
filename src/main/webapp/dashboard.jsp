<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String user = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
<link rel="stylesheet" href="css/Style.css">
</head>
<body>
<div>
  <h2>Welcome, <%= user %></h2>
  <a href="student/add.jsp"><button class="btn">Add Student</button></a>
  <a href="student/view.jsp"><button class="btn">View Students</button></a>
  <a href="student/search.jsp"><button class="btn">Search Student</button></a>
  <a href="logout"><button class="btn">Logout</button></a>
</div>
</body>
</html>
