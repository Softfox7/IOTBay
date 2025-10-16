<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>User Management Page</title>
    <%-- Dynamically set the base path for the entire page --%>
    <base href ="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/">
    <link rel="stylesheet" href="css/demo.css" type="text/css">
    <style>
        input[type="text"]{
            color: #006633; 
            width: 107%; 
            height: 30px;  
            display: inline-block; 
            border: none; 
            font-size: 14px;
            font-weight: bold;
            background: #f1f1f1; 
        }
    </style>
    </head>
    <body>
         <c:if test="${empty sessionScope.staff}">
                 window.location.href = "${pageContext.request.contextPath}";
        </c:if>
        <span class="topright">
            <a class="button" href="main.jsp">Main</a>
            <a class="button" href="logout.jsp">Logout</a>
            <a class="button" href="userManagement/list?f=c">Back</a>
        </span>  
        <h1 align="center">You are editing</h1>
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
        <c:if test="${not empty success}">
            <script>
                window.alert("${success}");
                window.location.href="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/userManagement/list?f=c";
             </script>
        </c:if>             
        <c:if test="${not empty param.staffId}">
                <h1 align="center">Staff ID: ${param.staffId}</h1>
                <hr>
                        <form action="userManagement/update" method="post">
        <div  style=" width:400px;height:400px;">
            <div  style=" position:absolute; top:50%;left:50%; margin-top:-200px; margin-left:-200px;">
               <table>
                   <tr><td>Email:</td><td><input type="text" placeholder="${param.email}" name="email"></td><td><input type="checkbox" value="y" name="nEmail"></td></tr>
                    <tr><td>Fisrt Name:</td><td><input type="text" placeholder="${param.fName}" name="fName"></td><td><input type="checkbox" value="y" name="nFName"></td></tr>
                    <tr><td>Last Name:</td><td><input type="text" placeholder="${param.lName}" name="lName"></td><td><input type="checkbox" value="y" name="nLName"></td></tr>
                    <tr><td>Password:</td><td><input type="password" placeholder="New password" name="password"></td><td><input type="checkbox" value="y" name="nPassword"></td></tr>
                    <tr><td>Date of Birth:</td><td><input type="date" name="dob"></td><td><input type="checkbox" value="y" name="nDOB"></td></tr>
                    <tr><td>Gender:</td>
                        <td>
                            <select name="gender">
                                    <option value="male">Male</option>
                                    <option value="female">Female</option>
                                    <option value="other">Other</option>
                            </select>
                        </td>
                        <td><input type="checkbox" value="y" name="Gender"></td>
                    </tr>
                    <tr><td>Phone:</td><td><input type="text" placeholder="${param.phone}" name="phone"></td><td><input type="checkbox" value="y" name="nPhone"></td></tr>
                    <tr>  <td>  Premission Leve<select name="pLevel">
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
                          
                        </td>><td><input type="checkbox" value="y" name="nLevel"></td>
                    </tr>
                    <tr>
                        <td>
                            Activate<select name="activate">
                                    <option value="Yes">Yes</option>
                                    <option value="No">No</option>
                                </select>
                        </td><td><input type="checkbox" value="y" name="nActivate"></td>
                    </tr>
                    </table>
                    <input type="hidden" name="f" value="s">
                    <input type="hidden" name="userId" value="${param.userId}">
                    <input type="hidden" name="staffId" value="${param.staffId}">
                <div>
                    <input  class="button" type="submit" value="Update">
                </div>
             </div>
        </div>  
        </form>        
        </c:if>
        <c:if test="${not empty param.customerId}">
                <h1 align="center">Customer ID: ${param.customerId}</h1>
                <hr>
          <form action="userManagement/update" method="post">
        <div  style=" width:400px;height:400px;">
            <div  style=" position:absolute; top:50%;left:50%; margin-top:-200px; margin-left:-200px;">
               <table>
                   <tr><td>Email:</td><td><input type="text" placeholder="${param.email}" name="email"></td><td><input type="checkbox" value="y" name="nEmail"></td></tr>
                    <tr><td>Fisrt Name:</td><td><input type="text" placeholder="${param.fName}" name="fName"></td><td><input type="checkbox" value="y" name="nFName"></td></tr>
                    <tr><td>Last Name:</td><td><input type="text" placeholder="${param.lName}" name="lName"></td><td><input type="checkbox" value="y" name="nLName"></td></tr>
                    <tr><td>Password:</td><td><input type="password" placeholder="New password" name="password"></td><td><input type="checkbox" value="y" name="nPassword"></td></tr>
                    <tr><td>Date of Birth:</td><td><input type="date" name="dob"></td><td><input type="checkbox" value="y" name="nDOB"></td></tr>
                    <tr><td>Gender:</td>
                        <td>
                            <select name="gender">
                                    <option value="male">Male</option>
                                    <option value="female">Female</option>
                                    <option value="other">Other</option>
                            </select>
                        </td>
                        <td><input type="checkbox" value="y" name="nGender"></td>
                    </tr>
                    <tr><td>Phone:</td><td><input type="text" placeholder="${param.phone}" name="phone"></td><td><input type="checkbox" value="y" name="nPhone"></td></tr>
                    </tr>
                    <tr>
                        <td>
                            Activate<select name="activate">
                                    <option value="Yes">Yes</option>
                                    <option value="No">No</option>
                                </select>
                        </td><td><input type="checkbox" value="y" name="nActivate"></td>
                    </tr>
                    </table>
                    <input type="hidden" name="f" value="c">
                    <input type="hidden" name="userId" value="${param.userId}">
                    <input type="hidden" name="customerId" value="${param.customerId}">
                <div>
                    <input  class="button" type="submit" value="Update">
                </div>
             </div>
        </div>  
        </form>        
        </c:if>                
    </body>
</html>
