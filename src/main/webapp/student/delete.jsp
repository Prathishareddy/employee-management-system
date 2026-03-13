<%@ page import="project1.dao.StudentDAO, project1.model.Student" %>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }

    String sid = request.getParameter("id");
    Student s = null;
    if (sid != null) {
        try {
            int id = Integer.parseInt(sid);
            StudentDAO dao = new StudentDAO();
            s = dao.getStudentById(id);
        } catch (Exception e) { e.printStackTrace(); }
    }
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Delete Student</title><link rel="stylesheet" href="../css/Style.css"></head>
<body>
<div>
  <h2>Delete Student</h2>
  <%
    if (s == null) {
      out.println("<p style='color:red'>Student not found.</p>");
      out.println("<a href='view.jsp' class='btn'>Back to List</a>");
    } else {
  %>
    <p>Are you sure you want to delete this student?</p>
    <p>ID: <%= s.getId() %></p>
    <p>Name: <%= s.getName() %></p>
    <form action="../deleteStudent" method="post">
      <input type="hidden" name="id" value="<%= s.getId() %>">
      <input class="btn" type="submit" value="Delete">
      <a href="view.jsp" class="btn">Cancel</a>
    </form>
  <%
    }
  %>

  <br><a href="../dashboard.jsp" class="btn">Dashboard</a>
  <a href="../logout" class="btn">Logout</a>
</div>
</body>
</html>
