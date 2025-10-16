<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>User Management Page</title>
    <%-- Dynamically set the base path for the entire page --%>
    <base href ="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/">
    <link rel="stylesheet" href="css/demo.css" type="text/css">
    </head>
    <body>
        <c:if test="${empty sessionScope.staff}">
            window.location.href = "${pageContext.request.contextPath}";
        </c:if>
        <script type="text/javascript">
            function show()
            {
                var value = document.getElementById("div1").style.display;
                if(value=="none")        
                    document.getElementById("div1").style.display="block";        
                else
                    document.getElementById("div1").style.display="none";
            }
        </script>
        <c:if test="${not empty errors}">
        <script>
                var error = "";
              <c:forEach items="${errors}" var="e">
                    error += "${e}\n" ;
                </c:forEach>
                window.alert(error);  
                window.history.back(-1);
       </script>
        </c:if>
        <c:if test="${not empty prompt}">
            <script>
                window.alert("${prompt}");     
             </script>
        </c:if>
        <span class="topright">
            <a class="button" href="main.jsp">Main</a>
            <a class="button" href ="logout.jsp">Logout</a>
        </span>       
        <h1 align="center">User Create</h1>
        <hr>
        <form action="userManagement/create" method="post">
        <div  style=" width:400px;height:400px;">
            <div  style=" position:absolute; top:50%;left:50%; margin-top:-200px; margin-left:-200px;">
               <table>
                    <tr><td>Email:</td><td><input type="text" placeholder="Enter email" name="email" required></td></tr>
                    <tr><td>Fisrt Name:</td><td><input type="text" placeholder="Enter Fisrt Name" name="fName" required></td></tr>
                    <tr><td>Last Name:</td><td><input type="text" placeholder="Enter Last Name" name="lName" required></td></tr>
                    <tr><td>Password:</td><td><input type="password" placeholder="Enter password" name="password" required></td></tr>
                    <tr><td>Date of Birth:</td><td><input type="date" name="dob" required></td></tr>
                    <tr><td>Gender:</td>
                        <td>
                            <select name="gender" required>
                                    <option value="male">Male</option>
                                    <option value="female">Female</option>
                                    <option value="other">Other</option>
                            </select>
                        </td>
                    </tr>
                    <tr><td>Phone:</td><td><input type="text" placeholder="Enter phone" name="phone" required></td></tr>
                    <tr>
                        <td>Is Staff<input type="checkbox" value="y" name="isStaff" onClick="show()"></td>
                        <td>
                            <div id="div1" style="display:none">
                                Premission Leve<select name="pLevel">
                                                    <option value="1">1</option>
                                                    <option value="2">2</option>
                                                    <option value="3">3</option>
                                                    <option value="4">4</option>
                                                    <option value="5">5</option>
                                                    <option value="6">6</option>  
                                                    <option value="7">7</option> 
                                                    <option value="8">8</option>    
                                                    <option value="9">9</option>      
                                                    <option value="10">10</option>                                                    
                                                </select>
                            </div>
                        </td>
                    </tr>
                    </table>
                <div>
                    <a class="button" href ="userManagement/list?f=c">Back</a>
                    <input  class="button" type="submit" value="Create">
                </div>
             </div>
        </div>  
        </form>
    </body>
</html>
