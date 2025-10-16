<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Management Page</title>
       <%-- Dynamically set the base path for the entire page --%>
        <base href ="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/">
        <link rel="stylesheet" href="css/demo.css" type="text/css">
    </head>
    <c:if test="${not empty sessionScope.staff || not empty sessionScope.customer}">
                <script type="text/javascript">
        alert("You are already logged, back to the index page");
        window.location.href = "index.jsp";
    </script>
    </c:if>
    <c:if test="${not empty error}">
            <script>
                window.alert("${error}");
             </script>
    </c:if>     
    <body>
        <form action="login"  method="post">
            <div  style=" width:400px;height:400px;">
                <div  style=" position:absolute; top:50%;left:50%; margin-top:-200px; margin-left:-200px;">
                      <table>
                            <tr><td>Email:</td><td><input type="text" placeholder="Enter email" name="email"
                                                          required></td></tr>
                            <tr><td>Password:</td><td><input type="password" placeholder="Enter password" name="password" required></td></tr>
                     </table>
                     <a class="button" href ="index.jsp">Cancel</a>
                     <input  class="button" type="submit" value="Login">
                </div>
            </div>
        </form>
    </body>
</html>