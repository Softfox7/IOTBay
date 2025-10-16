<%@page import="uts.isd.model.Payment"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/demo.css">
        <script type="text/javascript" src="js/script.js"></script>
        <title>Edit Payment Page</title>
        <style>
            .message{
            color:greenyellow;
            font-size: 50%;
            font-family: "Arial";
            }
            .err{
            color:tomato;
            font-size: 100%;
            font-family: "Arial";
            }
        </style>
    </head>
    <body onload="startTime()">
        <div><span class="time" id="time" ></span></div>
        <%
            String updated = (String) session.getAttribute("paymentUpdated");
            String methErr2 = (String) session.getAttribute("paymentEditMethErr");
            String amountErr2 = (String) session.getAttribute("paymentEditAmountErr");
            String cardNoErr2 = (String) session.getAttribute("paymentEditCardNoErr");
            String cvvErr2 = (String) session.getAttribute("paymentEditCvvErr");
            String expiryErr2 = (String) session.getAttribute("paymentEditExpiryErr");
            String ordErr2 = (String) session.getAttribute("paymentEditOrdErr");
        %>
        <h1>Edit Payment<span class ="message"> <%=(updated != null ? updated : "")%></span></h1>
        <form method="post" action="EditPaymentServlet">
            <table id="form_table">
                <tr><td>Payment ID:</td><td><input type="text" style="width:400px" name="editPaymentID" value="${editPayment.paymentID}" readonly></td></tr>
                <tr><td>Payment Method:</td><td><input type="text" style="width:400px"  placeholder="Choose one payment method from debit card/credit card" name="editPaymentMethod" value="${editPayment.paymentMethod}" required> <span class = "err" ><%=(methErr2 != null ? methErr2 : "")%></span></td></tr>
                <tr><td>Total Amount:</td><td><input type="text" style="width:400px" placeholder="Enter total amount" name="editPaymentAmount" value="${editPayment.paymentAmount}" required> <span class = "err" ><%=(amountErr2 != null ? amountErr2 : "")%></span></td></tr>
                <tr><td>Credit Card Number:</td><td><input type="text" style="width:400px" placeholder="Enter card number (16 numbers)" name="editCardNumber" value="${editPayment.cardNumber}"> <span class = "err" ><%=(cardNoErr2 != null ? cardNoErr2 : "")%></span></td></tr>
                <tr><td>Card CVV Number:</td><td><input type="text" style="width:400px" placeholder="Enter cvv number (last 3 digits)" name="editCvvNumber" value="${editPayment.cvvNumber}"> <span class = "err" ><%=(cvvErr2 != null ? cvvErr2 : "")%></span></td></tr>
                <tr><td>Card Expiry Date:</td><td><input type="text" style="width:400px" placeholder="Enter card expiry date (mm/yy)" name="editExpiryDate"  value="${editPayment.expiryDate}"> <span class = "err" ><%=(expiryErr2 != null ? expiryErr2 : "")%></span></td></tr>
                <tr><td>Order ID:</td><td><input type="text" style="width:400px" placeholder="Enter existing order ID" name="editOrderID"  value="${editPayment.orderID}" required> <span class = "err" ><%=(ordErr2 != null ? ordErr2 : "")%></span></td></tr>
                <tr><td></td>
                    <td><a href="viewPayment.jsp" class="button"> Cancel </a>
                        <input class="button" type="submit" value="Update">
                    </td>
                </tr>
            </table>
        </form>
                        <jsp:include page = "ClearPaymentError" flush="true"/>
    </body>
</html>