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
<head><meta charset="UTF-8"><title>Update Result</title><link rel="stylesheet" href="../css/Style.css"></head>
<body>
<div>
  <h2>Update Result</h2>
  <%
    if (s == null) {
      out.println("<p style='color:red'>Unable to load updated student.</p>");
    } else {
      out.println("<p>Student updated successfully.</p>");
      out.println("<p>ID: " + s.getId() + "</p>");
      out.println("<p>Name: " + s.getName() + "</p>");
      out.println("<p>Age: " + s.getAge() + "</p>");
    }
  %>

  <br><a href="view.jsp" class="btn">Back to List</a>
  <a href="../logout" class="btn">Logout</a>
</div>
</body>
</html>
