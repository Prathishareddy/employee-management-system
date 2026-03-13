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
<head><meta charset="UTF-8"><title>Update Student</title><link rel="stylesheet" href="../css/Style.css"></head>
<body>
<div>
  <h2>Update Student</h2>
  <%
    if (s == null) {
      out.println("<p style='color:red'>Student not found. <a href='view.jsp'>Go back</a></p>");
    } else {
  %>
    <form action="../updateStudent" method="post">
      <table>
        <tr><td>Id</td><td>: <input type="number" name="id" value="<%= s.getId() %>" readonly></td></tr>
        <tr><td>Name</td><td>: <input type="text" name="name" value="<%= s.getName() %>" required></td></tr>
        <tr><td>Age</td><td>: <input type="number" name="age" value="<%= s.getAge() %>" required></td></tr>
        <tr><td colspan="2" style="text-align:center"><input class="btn" type="submit" value="Update"></td></tr>
      </table>
    </form>
  <%
    }
  %>

  <br><a href="view.jsp" class="btn">Back to List</a>
  <a href="../logout" class="btn">Logout</a>
</div>
</body>
</html>
