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
        <span class="topright">
        <a class="button" href="main.jsp">Main</a>
        <a class="button" href="logout.jsp">Logout</a>
        <a class="button" onclick="javascript:window.history.back(-1);">Back</a>
        </span>  
        <h2 class="p" align="left">User deatils</h2>
        <hr>
        <c:choose>
            <c:when test="${not empty customer}">
                <p class ="p">User ID: ${customer.id}</p>
                <p class ="p">Customer ID: ${customer.customerId}</p>
                <p class ="p">First Name: ${customer.fName}</p>                        
                <p class ="p">Last Name: ${customer.lName}</p>
                <p class ="p">Email: ${customer.email}</p>
                <p class ="p">Phone: ${customer.phone}</p>
                <p class ="p">DOB: ${customer.dob}</p>
                <p class ="p">Gender: ${customer.gender}</p>
                <p class ="p">Created By: ${customer.createdBy}</p>
                <p class ="p">Created Date: ${customer.createdDate}</p>
                <p class ="p">User Status: ${customer.status}</p>
                <c:choose>
                    <c:when test="${customer.activate}">
                        <p class ="p">Activate: Yes
                    </c:when>
                    <c:otherwise>
                        <p class ="p">Activate: No
                    </c:otherwise>
                </c:choose>  
                <form action="userManagement_edit.jsp" method="post">
                    <input type="hidden" name="email" value="${customer.email}">
                    <input type="hidden" name="fName" value="${customer.fName}">
                    <input type="hidden" name="lName" value="${customer.lName}">
                    <input type="hidden" name="dob" value="${customer.dob}">
                    <input type="hidden" name="gender" value="${customer.gender}">
                    <input type="hidden" name="activatr" value="${customer.activate}">
                    <input type="hidden" name="phone" value="${customer.phone}">
                    <input type="hidden" name="customerId" value="${customer.customerId}">
                    <input type="hidden" name="userId" value="${customer.id}">
                    <input class="button" type="submit" value="Edit">
                </form>                                
                <hr>
                <h2 class="p">User Logs</h2>
                <c:forEach items="${customer.logs}" var="log">
                    <p class="p">Time: ${log.createdTime} &nbsp;&nbsp;&nbsp; Action: ${log.description}</p> 
                </c:forEach>                                 
            </c:when>
            <c:when test="${not empty staff}">
                <p class ="p">User ID: ${staff.id}</p>
                <p class="p">Staff ID: ${staff.staffId}</p>
                <p class ="p">Permission Level: ${staff.permissionLevel}</p>
                <p class ="p">First Name: </p>                        
                <p class ="p">Last Name: ${staff.lName}</p>
                <p class ="p">Email: ${staff.email}</p>
                <p class ="p">Phone: ${staff.phone}</p>
                <p class ="p">DOB: ${staff.dob}</p>
                <p class ="p">Gender: ${staff.gender}</p>
                <p class ="p">Created By: ${staff.createdBy}</p>
                <p class ="p">Created Date: ${staff.createdDate}</p>
                <p class ="p">User Status: ${staff.status}</p> 
                <c:choose>
                    <c:when test="${staff.activate}">
                        <p class ="p">Activate: Yes
                    </c:when>
                    <c:otherwise>
                        <p class ="p">Activate: No
                    </c:otherwise>
                </c:choose>
                <form action="userManagement_edit.jsp" method="post">
                    <input type="hidden" name="email" value="${staff.email}">
                    <input type="hidden" name="fName" value="${staff.fName}">
                    <input type="hidden" name="lName" value="${staff.lName}">
                    <input type="hidden" name="dob" value="${staff.dob}">
                    <input type="hidden" name="gender" value="${staff.gender}">
                    <input type="hidden" name="activatr" value="${staff.activate}">
                    <input type="hidden" name="phone" value="${staff.phone}">
                    <input type="hidden" name="staffId" value="${staff.staffId}">
                    <input type="hidden" name="permissionLevel" value="${staff.permissionLevel}">
                    <input type="hidden" name="userId" value="${staff.id}">
                    <input class="button" type="submit" value="Edit">
                </form>                  
                <hr>
                <h3 class="p">User Logs</h3>
                <c:forEach items="${staff.logs}" var="log">
                    <p class="p">Time: ${log.createdTime} &nbsp;&nbsp;&nbsp; Action: ${log.description}</p> 
                </c:forEach>              
            </c:when>
        </c:choose>
    </body>
</html>
