<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SignUp</title>
</head>
<style>
h1{
   padding-top:2px;

}

 input{
       
        border-radius: 40px;
        padding:2px 5px;
       

  }
  label{
      padding-left:10px;
  
  }
  div{
      padding-left:40%;
      padding-top:7px;
      }
  
button{
  padding-left:10px;
  padding-top:5px;
  text-align:center;
  text-decoration: none;
  display:flex;
  font-size: 15px;
  margin-left:5%;
  cursor: pointer;
   width:150px;
   height:30px;
   border-width:2px;
   border-radius:20px;
   background-color: #008CBA;
   
   
}

h3{

       text-align: center;
       font-size: 20px;
       color:red;
}


</style>
<body style="border:2px solid black;padding:5%;padding-bottom:90px;background-color: #d3d3d3;">
<h1 align="center" style="color:#6495ED;">Pentagon Space</h1>
<h1 align="center" style="color:#F08080;">Application form</h1>
      <%if(request.getAttribute("error")!=null){ %>
      <h3 class="failure"><%=request.getAttribute("error")%></h3>
       <%}%>
<div >
<form action="Signup" method="post">
<label for>Name:</label>
<input type="text" name="name" placeholder="enter your name" ><br><br>
<label for>Mobile:</label>
<input type="tel" name="phone" placeholder="enter your mobile"><br><br>
<label for>Email:</label>
<input type="email" name="mail" placeholder="enter your mail id "><br><br>
<label for>Branch:</label>
<input type="text" name="branch" placeholder="enter your branch "><br><br>
<label for>Location:</label>
<input type="text" name="loc" placeholder="enter your location "><br><br>
<label for>Choose Password:</label>
<input type="password" name="password" placeholder="enter the password" required><br><br>
<label for>Confirm Password:</label>
<input type="password" name="confirm" placeholder="Re-enter the password" required><br><br>
<button type="submit" value="login"> create account</button>already have an account?<a href="Login.jsp">login</a>

</form>
</div>
</body>
</html>
