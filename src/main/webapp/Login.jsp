<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>login </title>
</head>

<style>
 div{
    background:url("https://images.pexels.com/photos/1025469/pexels-photo-1025469.jpeg?_gl=1*1t4aoct*_ga*NTAzNzM2MzI2LjE3NTA5NjM4MzI.*_ga_8JE65Q40S6*czE3NTA5NjM4MzEkbzEkZzEkdDE3NTA5NjM5MzMkajIxJGwwJGgw");
    border: 2px solid black;
    width: 400px;
    height: 600px;
    background-color:#c0c0c0;
    color:white;
    border-radius: 40px;
    box-shadow: 0px 0px 10px rgb(0, 0, 0);
    background-size:cover;
    background-position: center;
    margin-left: 500px;
    margin-top: 100px;
    overflow:hidden;
}
form{
    display: inline;
    box-sizing:border-box;
    padding: 40px;
    width: 100%;
    height: 100%;
    backdrop-filter: brightness(50%);
    flex-direction:column;
    display: flex;
    gap: 10px;
    
}
h1{
    font-weight: normal;
    font-family: 'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif;
    font-size: 30px;
    text-shadow: 0px 0px 2px ,rgba(red, green, blue, alpha);
    margin-bottom:40px;
    color:ffffff;
}
label{
    color: rgba(255,255,255,0.5);
    height: 20px;
    line-height: 60px;
    border-radius: 40px;
    padding: 0px 8px;
    border: none;
    margin-bottom: 20px;
    color:white;
}
input{
    background:rgba(255,255,255,0.7);
    height: 30px;
    line-height: 40px;
    border-radius: 30px;
    padding: 0px 20px;
    color:black;
    outline-color: red;

}
.one{
	background-color:#E50954;
    height:40px;
    line-height: 40px;
    border-radius: 30px;
    margin:8px 0px;
    text-shadow: 0px 0px 2px rgba(0,0,0,0.3);
    color:#ffffff;
    text-align: center;
    cursor: pointer;
    font-size: 17px;
}

a{
color:orange;
text-decoration: none;

}

a:hover {
  color: red;

}

.form:hover{
 
    transform: rotate(360deg);
    

}
h2{

 color:red;
 opacity: inherit;

}


</style>

<body>

   <div>
        <form action="login" method="post">
            <h1>LOG IN</h1><hr>
            
            <%if(request.getAttribute("success")!=null){ %>
          <h2 class="success"><%=request.getAttribute("success")%></h2>
          <%}%>
          
          <%if(request.getAttribute("error")!=null){ %>
          <h2 class="failure"><%=request.getAttribute("error")%></h2>
          <%}%>
            
            
            <label>Email:</label>
            <input type="email" name="mail" placeholder="enter mail id" >
            <label>Password:</label>
            <input type="password" name="password" placeholder="enter password">
            <input type="submit" class="one" value="login"><a href="forgotPassword.jsp">forgot password?</a>
            <br>
            <p style="text-align:left; color:ffffff;">
              Don't have an account ?
              <a href="SignUp.jsp">SignUp</a>
              </p>
        </form>
        </div>
        

</body>
</html>