<%@ page import="uts.isd.model.Product" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jstl/core_rt"%>  

<!DOCTYPE html>
<html>
    <head>
        <jsp:include page = "ViewProductServlet" flush="true"/>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/demo.css">
        <title>View Product Page</title>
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
        <h1 align="center">Product List</h1>
        <form method="post" action="ViewProductServlet">
        <table align="center">
            <thead >
               <tr>
                <th>Product ID</th>
                <th>Product Name</th>
                <th>Product Type</th>
                <th>Product Price</th>
                <th>Product Quantity</th>
        
                <th>Edit</th>
                <th>Delete</th>
               </tr>
            </thead>
            <tbody>
            
             <c:forEach items="${products}" var="product">
                <tr>
                    <td><c:out value="${product.product_ID}" /></td>
                    <td><c:out value="${product.product_name}" /></td>
                    <td><c:out value="${product.product_type}" /></td>
                    <td><c:out value="${product.product_price}" /></td>
                    <td><c:out value="${product.product_quantity}" /></td>
                    <td><a href="ViewProductServlet?do=editp&id=${product.product_ID}">Edit</a></td>
                    <td><a href="ViewProductServlet?do=del&id=${product.product_ID}" Onclick="javascript:return confirm('Confirm deletion?');">Delete</a></td>
                   
                </tr>
            </c:forEach>
          
        </tbody>
        </table>
        </form>

        <br><br><br><br><br><br><br><br>
        <div align="center">
            <a class="button" href="index.jsp">Index Page</a>
            <a class="button" href="addproduct.jsp">Create Product</a>
            <a class="button" href="searchProduct.jsp">Search Product</a>
        </div>
    </body>
</html>

