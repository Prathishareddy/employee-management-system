<%@ page contentType="text/html; charset=UTF-8" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Student</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/Style.css">
</head>

<body>
<div>
  <h2>Search Student by ID</h2>

  <form action="<%=request.getContextPath()%>/searchStudent" method="post">
    <input type="number" name="id" placeholder="Enter ID" required>
    <input class="btn" type="submit" value="Search">
  </form>

  <br>
  <a href="<%=request.getContextPath()%>/dashboard.jsp" class="btn">Dashboard</a>
  <a href="<%=request.getContextPath()%>/logout" class="btn">Logout</a>
</div>
</body>
</html>
