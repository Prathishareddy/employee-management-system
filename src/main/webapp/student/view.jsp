<%@ page import="java.util.*, project1.dao.StudentDAO, project1.model.Student" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>View Students</title><link rel="stylesheet" href="../css/Style.css"></head>
<body>
<div>
  <h2>All Students</h2>
  <table border="1" style="margin:auto; background:white; color:black;">
    <tr><th>ID</th><th>Name</th><th>Age</th><th>Actions</th></tr>
    <%
      StudentDAO dao = new StudentDAO();
      List<Student> list = dao.getAllStudents();
      for (Student s : list) {
    %>
      <tr>
        <td><%= s.getId() %></td>
        <td><%= s.getName() %></td>
        <td><%= s.getAge() %></td>
        <td>
          <a href="update.jsp?id=<%= s.getId() %>">Edit</a> |
          <a href="delete.jsp?id=<%= s.getId() %>">Delete</a>
        </td>
      </tr>
    <%
      }
    %>
  </table>

  <br><a href="../dashboard.jsp" class="btn">Dashboard</a>
  <a href="../logout" class="btn">Logout</a>
</div>
</body>
</html>
