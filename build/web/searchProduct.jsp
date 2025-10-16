<%@ page import="uts.isd.model.Product" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jstl/core_rt"%>  
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/demo.css">
        <title>Search Product Page</title>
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
        <form method="post" action="SearchProductServlet">
            <table>
                <tbody>
                <tr>
                    <td align="right">Product Name:</td>
                    <td>
                        <input type="text" name="findName" style="width:100px" placeholder="${findName}" required/>
                    </td>
                    <td align="right">Product Type:</td>
                    <td>
                        <select name="findType" id="findType" placeholder${findType}" >
                             <option value="Software">Software</option><!-- comment -->
                             <option value="Computer">Computer</option><!-- comment -->
                             <option value="Other">Other</option><!-- comment -->
                         </select>
                    </td>
                    <td><input class="button" type="submit" value="Search"></td>
                </tr>
                </tbody>
            </table>
                    <br><br>
        <table align="center">
            <thead >
               <tr>
                <th>Product ID</th>
                <th>Product Name</th>
                <th>Product Type</th>
                <th>Product Price</th>
                <th>Product Quantity</th>
                
               </tr>
            </thead>
            <tbody>
                <tr>
                    <td>${searchProduct.product_ID}</td>
                    <td>${searchProduct.product_name}</td>
                    <td>${searchProduct.product_type}</td>
                    <td>${searchProduct.product_price}</td>
                    <td>${searchProduct.product_quantity}</td>
                   
                </tr>
        </tbody>
        </table>
        </form>

        <br><br><br><br><br><br><br><br>
        <div align="center">
            <a class="button" href="productmain.jsp">Cancel</a>
        </div>
    </body>
</html>
