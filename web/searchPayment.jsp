<%@ page import="uts.isd.model.Payment" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jstl/core_rt"%>  
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/demo.css">
        <title>Search Payment Page</title>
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
        <form method="post" action="SearchPaymentServlet">
            <table>
                <tbody>
                <tr>
                    <td align="right">Payment ID:</td>
                    <td>
                        <input type="text" name="findPaymentID" style="width:100px" placeholder="${findID}" required/>
                    </td>
                    <td align="right">Payment Date:</td>
                    <td>
                        <input type="date" name="findPaymentDate" style="width:100px" required>
                    </td>
                    <td><input class="button" type="submit" value="Search"></td>
                </tr>
                </tbody>
            </table>
                    <br><br>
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
                <c:choose>
                <c:when test="${searchPayment.paymentStatus=='Waiting'}">
                <tr>
                    <td>${searchPayment.paymentID}</td>
                    <td>${searchPayment.paymentMethod}</td>
                    <td>${searchPayment.paymentDate}</td>
                    <td>${searchPayment.paymentAmount}</td>
                    <td>${searchPayment.cardNumber}</td>
                    <td>${searchPayment.cvvNumber}</td>
                    <td>${searchPayment.expiryDate}</td>
                    <td>${searchPayment.paymentStatus}</td>
                    <td>${searchPayment.orderID}</td>
                    <td><a href="SearchPaymentServlet?paymentdo=submit&id=${searchPayment.paymentID}" Onclick="javascript:return confirm('Are you sure you want to submit this payment? This payment cannot be changed after submission.');">Submit</a></td>
                    <td><a href="SearchPaymentServlet?paymentdo=editbefore&id=${searchPayment.paymentID}">Edit</a></td>
                    <td><a href="SearchPaymentServlet?paymentdo=del&id=${searchPayment.paymentID}" Onclick="javascript:return confirm('Confirm deletion?');">Delete</a></td>
                </tr>
                </c:when>
                <c:otherwise>
                <tr>
                    <td>${searchPayment.paymentID}</td>
                    <td>${searchPayment.paymentMethod}</td>
                    <td>${searchPayment.paymentDate}</td>
                    <td>${searchPayment.paymentAmount}</td>
                    <td>${searchPayment.cardNumber}</td>
                    <td>${searchPayment.cvvNumber}</td>
                    <td>${searchPayment.expiryDate}</td>
                    <td>${searchPayment.paymentStatus}</td>
                    <td>${searchPayment.orderID}</td>
                </tr>
                </c:otherwise>
                </c:choose>
        </tbody>
        </table>
        </form>

        <br><br><br><br><br><br><br><br>
        <div align="center">
            <a class="button" href="viewPayment.jsp">Cancel</a>
        </div>
    </body>
</html>