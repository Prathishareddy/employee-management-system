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
<title>Add Student</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/Style.css">
</head>

<body>
<div>
  <h2>Add Student</h2>

  <form action="<%=request.getContextPath()%>/addStudent" method="post">
    <table>
      <tr><td>Id</td><td>: <input type="number" name="id" required></td></tr>
      <tr><td>Name</td><td>: <input type="text" name="name" required></td></tr>
      <tr><td>Age</td><td>: <input type="number" name="age" required></td></tr>
      <tr><td>Password</td><td>: <input type="password" name="password" required></td></tr>
      <tr>
        <td colspan="2" style="text-align:center">
          <input class="btn" type="submit" value="Add Student">
        </td>
      </tr>
    </table>
  </form>

  <br>
  <a href="<%=request.getContextPath()%>/dashboard.jsp" class="btn">Dashboard</a>
  <a href="<%=request.getContextPath()%>/logout" class="btn">Logout</a>

  <% if ("1".equals(request.getParameter("success"))) { %>
      <p style="color:green">Student added successfully.</p>
  <% } %>

  <% if ("1".equals(request.getParameter("error"))) { %>
      <p style="color:red">Error while adding student.</p>
  <% } %>
</div>
</body>
</html>
