<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="uts.isd.model.User" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="css/demo.css">
    <title>IoTBay Index</title>
</head>
<body>
    <h1 style="text-align: center;margin-top: 50px;">IoTBay Application Home Page</h1>
    <c:choose>
        <c:when test="${empty sessionScope.staff && empty sessionScope.customer}">
            <h2 style="text-align: center;color: #fff;">  You are not logged in    </h2>
            <div>
                <a style="margin-left: 40%;" class="button" href ="register.jsp">Register</a>
                <a style="margin-left: 5%;" class="button" href ="login.jsp">Login</a>
            </div>
        </c:when>
        <c:otherwise>
            <c:if test="${not empty sessionScope.staff}">
                <p style="text-align: center;color: #fff"> You are logged in as ${staff.fName} ${staff.lName} &lt${staff.email}&gt</p>
            </c:if>
            <c:if test="${not empty sessionScope.customer}">
                <p style="text-align: center;color: #fff"> You are logged in as ${customer.fName} ${customer.lName} &lt${customer.email}&gt </p>
            </c:if>
            <a style="margin-left: 40%;"class ="button" href="logout.jsp"> Logout </a> &nbsp &nbsp &nbsp
            <a class ="button" href="main.jsp"> Main</a>
        </c:otherwise>
    </c:choose>
</body>
</html>