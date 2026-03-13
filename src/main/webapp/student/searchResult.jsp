<%@ page import="project1.model.Student" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    Student s = (Student) request.getAttribute("student");
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Search Result</title><link rel="stylesheet" href="../css/Style.css"></head>
<body>
<div>
  <h2>Search Result</h2>
  <%
    if (s == null) {
      out.println("<p style='color:red'>No student found.</p>");
    } else {
  %>
      <p>ID: <%= s.getId() %></p>
      <p>Name: <%= s.getName() %></p>
      <p>Age: <%= s.getAge() %></p>
  <%
    }
  %>

  <br><a href="search.jsp" class="btn">Search Again</a>
  <a href="../dashboard.jsp" class="btn">Dashboard</a>
  <a href="../logout" class="btn">Logout</a>
</div>
</body>
</html>
