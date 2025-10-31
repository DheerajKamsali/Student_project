<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>update account</title>
</head>
<style>

div{
   
      padding-left:40%;
      padding-top:7px;

}

button{
 
      margin-right: 80px;
      border-radius: 10px;
      background-color: rgba();
      color: red;
}
input{

    border-radius:10px;
    box-sizing: border-box;
    outline-color: green;     
}

a{
 
 text-decoration: none;
 font-style: normal; 

}


</style>
<body style="border:2px solid black;padding:4%;padding-bottom:90px;background-color: #d3d3d3; border-width: thick;">
<h1 align="center" style="color:black;">Pentagon Space</h1>
<h1 align="center" style="color:#F08080;">Update Account</h1>

<div >
<form action="Signup" method="post">
<label for>Enter Your Name:</label>
<input type="text" name="name" placeholder="enter your name" ><br><br>
<label for>Enter Your Mobile:</label>
<input type="tel" name="phone" placeholder="enter your mobile"><br><br>
<label for>Enter your Email id:</label>
<input type="email" name="mail" placeholder="enter your mail id "><br><br>
<label for>Enter Your Branch:</label>
<input type="text" name="branch" placeholder="enter your branch "><br><br>
<label for>Enter Your Location:</label>
<input type="text" name="loc" placeholder="enter your location "><br><br>

<button type="submit" value="update"> Update account</button><button><a href="Login.jsp">BACK</a></button>

</form>
</div>

</body>
</html>