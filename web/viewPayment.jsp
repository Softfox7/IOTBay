<%@ page import="uts.isd.model.Payment" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jstl/core_rt"%>  
<!DOCTYPE html>
<html>
    <head>
        <jsp:include page = "ViewPaymentServlet" flush="true"/>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/demo.css">
        <title>View Payment Page</title>
        <style>
            .message{
            color:greenyellow;
            font-size: 50%;
            font-family: "Arial";
            }
            table {
                border-collapse: collapse;
            }
            table, td, th {
                border: 1px solid black ;
            }
            th{
                background-color:greenyellow;
                color:black;
            }
            td{
                color: coral;
            }
        </style>
    </head>
    <body>
        <h1 align="center">Payment List</h1>
        <div align="center">
            <a class="button" href="index.jsp">Back to Index Page</a>
            <a class="button" href="createPayment.jsp">Create Payment</a>
            <a class="button" href="searchPayment.jsp">Search Payment</a>
        </div>
        <br>
        <form method="post" action="ViewPaymentServlet">
        <table align="center">
            <thead >
               <tr>
                <th>Payment ID</th>
                <th>Payment Method</th>
                <th>Payment Date</th>
                <th>Payment Amount</th>
                <th>Credit Card Number</th>
                <th>Credit Card CVV Number</th>
                <th>Credit Card Expiry Date</th>
                <th>Payment Status</th>
                <th>Order ID</th>
                <th>Submit</th>
                <th>Edit</th>
                <th>Delete</th>
               </tr>
            </thead>
            <tbody>
            <c:forEach items="${waitingPayments}" var="payment">
                <tr>
                    <td><c:out value="${payment.paymentID}" /></td>
                    <td><c:out value="${payment.paymentMethod}" /></td>
                    <td><c:out value="${payment.paymentDate}" /></td>
                    <td><c:out value="${payment.paymentAmount}" /></td>
                    <td><c:out value="${payment.cardNumber}" /></td>
                    <td><c:out value="${payment.cvvNumber}" /></td>
                    <td><c:out value="${payment.expiryDate}" /></td>
                    <td><c:out value="${payment.paymentStatus}" /></td>
                    <td><c:out value="${payment.orderID}" /></td>
                    <td><a href="ViewPaymentServlet?paymentdo=submit&id=${payment.paymentID}" Onclick="javascript:return confirm('Are you sure you want to submit this payment? This payment cannot be changed after submission.');">Submit</a></td>
                    <td><a href="ViewPaymentServlet?paymentdo=editbefore&id=${payment.paymentID}">Edit</a></td>
                    <td><a href="ViewPaymentServlet?paymentdo=del&id=${payment.paymentID}" Onclick="javascript:return confirm('Confirm deletion?');">Delete</a></td>
                </tr>
            </c:forEach>
            <c:forEach items="${finishedPayments}" var="payment">
                <tr>
                    <td><c:out value="${payment.paymentID}" /></td>
                    <td><c:out value="${payment.paymentMethod}" /></td>
                    <td><c:out value="${payment.paymentDate}" /></td>
                    <td><c:out value="${payment.paymentAmount}" /></td>
                    <td><c:out value="${payment.cardNumber}" /></td>
                    <td><c:out value="${payment.cvvNumber}" /></td>
                    <td><c:out value="${payment.expiryDate}" /></td>
                    <td><c:out value="${payment.paymentStatus}" /></td>
                    <td><c:out value="${payment.orderID}" /></td>
                </tr>
            </c:forEach>
        </tbody>
        </table>
        </form>

        <br><br><br><br><br><br><br><br>
    </body>
</html>