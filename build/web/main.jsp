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
    <body>
         <h1 align="center">Select your Action </h1>
         <br>
        <div>
        <a class="button" href="productmain.jsp">View Product</a>
        <c:if test="${not empty sessionScope.staff}">
            <a class ="button" href="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/userManagement/list?f=c">Customer List</a>
        </c:if> 
        <a class="button" href="viewPayment.jsp">View Payment</a>
        <a class="button" href="logout.jsp">Logout</a>
    </div>
    </body>
</html>
