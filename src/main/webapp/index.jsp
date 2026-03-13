<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Register</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<div>
  <div class="logo"><img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS9lAQj0VnvhEX2Q36NblQpuvjKgIUwWJsnSQ&s" alt="logo"></div>

  <h2>Student Register form</h2>

  <form action="addStudent" method="post">
  <table>
  <tr><td>Id</td><td>: <input type="number" id="Id" name="id" required></td></tr>
  <tr><td>Name</td><td>: <input type="text" id="Name" name="name" required></td></tr>
  <tr><td>Age</td><td>: <input type="number" id="Age" name="age" required></td></tr>
  <tr><td>Password</td><td>: <input type="password" name="password" required></td></tr>
  <tr><td colspan="2" style="text-align:center">
    <input type="submit" class="btn" value="Register"><br><br>
    <div>Already registered? <a href="login.jsp">Login</a></div>
  </td></tr>
  </table>
  </form>

</div>
</body>
</html>
