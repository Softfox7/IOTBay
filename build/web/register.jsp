<%--
<%@ page import="uts.isd.model.Users" %>
<%@ page import="uts.isd.model.User" %>
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/demo.css">
    <title>Register</title>
</head>
<body>
    <script>
        alert("Registration function is temporarily disabled");
        window.location.href = "index.jsp";
    </script>
<%--
<%
        if(session.getAttribute("user") != null)
        {
            %>
            <script type="text/javascript">
                 alert("You are already registered, back to the index page");
                 window.location.href = "index.jsp";
                </script>
       <% }
        else
       {
           String email = request.getParameter("email2");
           String name = request.getParameter("name2");
           String password = request.getParameter("password2");
           String dob = request.getParameter("dob2");
           String gender = request.getParameter("gender2");
           String favcol = request.getParameter("favcol2");
           String tos = request.getParameter("tos2");
           %>
        <form action="welcome.jsp" name="form1" method="post">
            <input type="hidden" name="email" value="<%= email%>">
            <input type="hidden" name="name" value="<%= name%>">
            <input type="hidden" name="password" value="<%= password%>">
            <input type="hidden" name="dob" value="<%= dob%>">
            <input type="hidden" name="gender" value="<%= gender%>">
            <input type="hidden" name="favcol" value="<%= favcol%>">
            <input type="hidden" name="tos" value="<%= tos%>">
        </form>
         <%  if ( email != null)
           {
               Users users = (Users)application.getAttribute("users");
               if (users != null)
               {
                   User user = users.find(email);
                   if ( user != null && email.equals(user.getEmail()))
                   {
                        %>
                        <script type="text/javascript">
                            alert("This email is already registered, Please login or use a new email");
                        </script>
                 <% }
                   else
                 {
                     %>
                            <script type="text/javascript">
                                setTimeout("document.form1.submit()",1);
                            </script>
        <%       }
               }
               else
              {
                  %>
                        <script type="text/javascript">
                            setTimeout("document.form1.submit()",1);
                        </script>
            <%   }
           }
       }
       %>
    <form action="register.jsp" name="form2" method="post">
        <div  style=" width:400px;height:400px;">
                <div  style=" position:absolute; top:50%;left:50%; margin-top:-200px; margin-left:-200px;">
                     <table>
                            <tr><td>Email:</td><td><input type="text" placeholder="Enter email" name="email2" required></td></tr>
                            <tr><td>Name:</td><td><input type="text" placeholder="Enter name" name="name2" required></td></tr>
                            <tr><td>Password:</td><td><input type="password" placeholder="Enter password" name="password2" required></td></tr>
                            <tr><td>Date of Birth:</td><td><input type="date" name="dob2" required></td></tr>
                            <tr><td>Gender:</td>
                                <td>
                                    <select name="gender2" required>
                                        <option value="male">Male</option>
                                        <option value="female">Female</option>
                                        <option value="other">Other</option>
                                    </select>
                                </td>
                            </tr>
                            <tr><td>Favourite Color:</td><td><input type="text" placeholder="Enter favourite color" name="favcol2" required></td></tr>
                            <tr><td>Agree to TOS:</td><td><input type="checkbox" name="tos2" value="yes"></td></tr>
                    </table>
                <div>
                    <a class="button" href ="index.jsp">Cancel</a>
                    <input  class="button" type="submit" value="Register">
                </div>
             </div>
        </div>
        
       
    </form>
--%>
</body>
</html>