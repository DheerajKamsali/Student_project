<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>forgot password</title>
</head>
<body style="text-align:center;">

<form action="forgotPassword" method="post">
<h1>pentagon space</h1>
<h3>update your password here</h3>

<%if(request.getAttribute("error")!=null){%>
    <h3 class="success" style="color:red;text-align: center;"><%=request.getAttribute("error") %></h3>
  <%}%>

<label for>Mobile:</label>
<input type="tel" name="phone" placeholder="enter your mobile"><br><br>
<label for>Email:</label>
<input type="email" name="mail" placeholder="enter your mail id "><br><br>
<label for>Choose Password:</label>
<input type="password" name="password" placeholder="enter the password" required><br><br>
<label for>Confirm Password:</label>
<input type="password" name="confirm" placeholder="Re-enter the password" required><br><br>
<button type="submit" value="update_account" style="border-radius:5px; background-color:aqua;margin-right:80px;"> Update password</button>
<a href="Login.jsp" style="text-decoration: none;font-size: 15px">Back</a>

</form>

</body>
</html>