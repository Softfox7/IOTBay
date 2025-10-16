
<%@page import="uts.isd.model.dao.LogDAO"%>
<%@page import="uts.isd.model.dao.UserDAO"%>
<%@page import="uts.isd.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/demo.css">
        <script type="text/javascript" src="js/jump.js"></script>
        <title>Logout Page</title>
    </head>
    <body>
        <%
            if(session.getAttribute("staff") == null && session.getAttribute("customer") == null)
            { %>
            <script>
                window.location.href = "index.jsp";
            </script>
         <%   }
        else{
        %>
        <p class="p">You have logged out. <span id="count">3</span> seconds or click
            <a class="link" href="index.jsp">here</a>
            to go to the home page</p>
        <% 
            User user = session.getAttribute("staff") != null ? (User)session.getAttribute("staff") : (User)session.getAttribute("customer");
            int id = user.getId();
            LogDAO.createUserLog(id, 301);
            UserDAO.updateStatus(id, 10);
            session.invalidate(); %>
        <script type="text/javascript">
            countDown(3,"index.jsp");
        </script>
        <% } %>
    </body>
</html>
