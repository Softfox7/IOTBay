<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Management Page</title>
       <%-- Dynamically set the base path for the entire page --%>
        <base href ="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/">
        <link rel="stylesheet" href="css/demo.css" type="text/css">
        <style>
            a.r:link { 
                color:#FF0000; 
                text-decoration:underline; 
            } 
            a.g:link { 
                color:#00FF00; 
                text-decoration:underline; 
            }  
        </style>
    </head>
    <body>
        <script type="text/javascript">
            function del(id){
                var confirm = window.confirm("Are you sure you want to delete it?")
                if(confirm)
                    document.location.href = "${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/userManagement/delete?userId=" + id;
            }
        </script>
        <c:choose>
            <%-- Use for testing
            <c:when test="${not empty test}">
                                <script>
                    window.alert("${test}");
                    window.location.href="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/userManagement/list?f=s";
                </script>
            </c:when>
             --%>
             <c:when test="${empty sessionScope.staff}">
                 window.location.href = "${pageContext.request.contextPath}";
             </c:when>
            <c:when test="${not empty staffSearchError}">
                <script>
                    window.alert("${staffSearchError}");
                    window.location.href="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/userManagement/list?f=s";
                </script>
            </c:when>
            <c:when test="${not empty customerSearchError}">
                <script>
                    window.alert("${customerSearchError}");
                    window.location.href="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/userManagement/list?f=c";
                </script>
            </c:when>                
            <c:when test="${not empty staffNotFound}">
                <script>
                    window.alert("${staffNotFound}");
                    window.location.href="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/userManagement/list?f=s";
                </script>
            </c:when>
            <c:when test="${not empty customerNotFound}">
                <script>
                    window.alert("${customerNotFound}");
                    window.location.href="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/userManagement/list?f=c";
                </script>
            </c:when>           
            <c:when test="${not empty staffs}">
            <span class="topright">
                <a class="button" href="userManagement/list?f=c">Customers</a>
                <a class="button" href="main.jsp">Main</a>
                <a class="button" href="userManagement_create.jsp">Create</a>
                <a class="button" href ="logout.jsp">Logout</a>
            </span>                 
                <h1 align="center">Staffs List </h1>
                <hr>
                <form action="userManagement/search" method="get">
                <div id="searchBar">
                    <input type="hidden" name="f" value="s">
                    <input type="text" name="searchText" required>
                    <p class="p">
                        ID<input type="radio" value="ID" name="sType" required>
                        Full Name<input type="radio" value="Name" name="sType">
                        Phone<input type="radio" value="Phone" name="sType">
                        <input class="button" type="submit" value="Search">
                    </p>
                </div>                    
                </form>
                <table border ="1px" align="center" width="50%">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Status</th>
                        <th>Activate</th>
                        <th>Operation</th>
                    </tr>
                    <c:forEach items="${staffs}" var="staff">
                        <tr>
                            <td>${staff.staffId}</td>
                            <td>${staff.fName} ${staff.lName}</td>
                            <td>${staff.email}</td>
                            <td>${staff.phone}<c:if test="${empty staff.phone}">NULL</c:if></td>
                            <td>${staff.status}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${staff.activate}">
                                        Yes
                                    </c:when>
                                    <c:otherwise>
                                        No
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <a href="userManagement/edit?f2=s&staffId=${staff.staffId}" class="g">Detail </a>|
                                <a href="javascript:void(0)" class="r"onclick="del(${staff.id})">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </c:when>
            <c:when test="${not empty customers}">
            <span class="topright">
                <a class="button" href="userManagement/list?f=s">Staffs</a>
                <a class="button" href="main.jsp">Main</a>
                <a class="button" href="userManagement_create.jsp">Create</a>
                <a class="button" href="logout.jsp">Logout</a>
            </span>                       
                <h1 align="center">Customers List </h1>
                <hr>
                <form action="userManagement/search" method="get">
                <div id="searchBar">
                    <input type="hidden" name="f" value="c">
                        <input type="text" name="searchText" required>
                        <p class="p">
                            ID<input type="radio" value="ID" name="sType" required>
                            Full Name<input type="radio" value="Name" name="sType">
                            Phone<input type="radio" value="Phone" name="sType">
                            <input class="button" type="submit" value="Search">
                        </p>
                </div>                    
                </form>
                <table border ="1px" align="center" width="50%">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Status</th>
                        <th>Activate</th>
                        <th>Operation</th>
                    </tr>
                    <c:forEach items="${customers}" var="customer">
                        <tr>
                            <td>${customer.customerId}</td>
                            <td>${customer.fName} ${customer.lName}</td>
                            <td>${customer.email}</td>
                            <td>${customer.phone}<c:if test="${empty customer.phone}">NULL</c:if></td>
                            <td>${customer.status}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${customer.activate}">
                                        Yes
                                    </c:when>
                                    <c:otherwise>
                                        No
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <a href="userManagement/edit?f2=c&customerId=${customer.customerId}" class="g">Detail </a>|
                                <a href="javascript:void(0)" class="r" onclick="del(${customer.id})">Delete</a>
                            </td>                            
                        </tr>
                    </c:forEach>
                </table>                
            </c:when>
        </c:choose>
    </body>
</html>
