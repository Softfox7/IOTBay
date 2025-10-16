<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/demo.css">
        <script type="text/javascript" src="js/script.js"></script>
        <title>Create Payment Page</title>
        <style>
            .message{
            color:greenyellow;
            font-size: 100%;
            font-family: "Arial";
            }
            .err{
            color:tomato;
            font-size: 50%;
            font-family: "Arial";
            }
        </style>
    </head>
    <body onload="startTime()">
        <div><span class="time" id="time" ></span></div>
        <%
            String existErr = (String) session.getAttribute("paymentExistErr");
            String idErr = (String) session.getAttribute("paymentIdErr");
            String methErr = (String) session.getAttribute("paymentMethErr");
            String amountErr = (String) session.getAttribute("paymentAmountErr");
            String cardNoErr = (String) session.getAttribute("paymentCardNoErr");
            String cvvErr = (String) session.getAttribute("paymentCvvErr");
            String expiryErr = (String) session.getAttribute("paymentExpiryErr");
            String ordErr = (String) session.getAttribute("paymentOrdErr");
        %>
        <h1>Create Payment<span class ="err"> <%=(existErr != null ? existErr : "")%></span></h1>
        <form method="post" action="CreatePaymentServlet">
            <table id="form_table">
                <tr><td>Payment ID:</td><td><input type="text" style="width:600px" placeholder="<%=(idErr != null ? idErr : "Enter payment ID")%>" name="paymentID" required></td></tr>
                <tr><td>Payment Method:</td><td><input type="text" style="width:600px" placeholder="<%=(methErr != null ? methErr : "Choose one payment method from debit card/credit card")%>" name="paymentMethod" required></td></tr>
                <tr><td>Total Amount:</td><td><input type="text" style="width:600px" placeholder="<%=(amountErr != null ? amountErr : "Enter total amount")%>" name="paymentAmount" required></td></tr>
                <tr><td>Credit Card Number:</td><td><input type="text" style="width:600px" placeholder="<%=(cardNoErr != null ? cardNoErr : "Enter card number (16 numbers)")%>" name="cardNumber"></td></tr>
                <tr><td>Card CVV Number:</td><td><input type="text" style="width:600px" placeholder="<%=(cvvErr != null ? cvvErr : "Enter cvv number (last 3 digits)")%>" name="cvvNumber"></td></tr>
                <tr><td>Card Expiry Date:</td><td><input type="text" style="width:600px" placeholder="<%=(expiryErr != null ? expiryErr : "Enter card expiry date (mm/yy)")%>" name="expiryDate" required></td></tr>
                <tr><td>Order ID:</td><td><input type="text" style="width:600px" placeholder="<%=(ordErr != null ? ordErr : "Enter existing order ID")%>" name="orderID" required></td></tr>
                <tr><td></td>
                    <td><a href="viewPayment.jsp" class="button"> Cancel </a>
                        <input class="button" type="submit" value="Create">
                    </td>
                </tr>
            </table>
        </form>
                        <jsp:include page = "ClearPaymentError" flush="true"/>
    </body>
</html>