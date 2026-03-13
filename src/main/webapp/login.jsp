<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<div>
  <div class="logo"><img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS9lAQj0VnvhEX2Q36NblQpuvjKgIUwWJsnSQ&s" alt="logo"></div>
  <h2>Login to Student Portal</h2>

  <form action="login" method="post">
    <table>
      <tr><td>User name</td><td>: <input type="text" name="name" required></td></tr>
      <tr><td>Password</td><td>: <input type="password" name="password" required></td></tr>
      <tr><td colspan="2" style="text-align:center">
        <input type="submit" class="btn" value="Login"><br><br>
        <span>Don't have an account? <a href="index.jsp">Register</a></span>
      </td></tr>
    </table>
  </form>

  <%
    String err = request.getParameter("error");
    if ("1".equals(err)) {
  %>
    <p style="color:red">Invalid credentials. Try again.</p>
  <%
    }
  %>

</div>
</body>
</html>
