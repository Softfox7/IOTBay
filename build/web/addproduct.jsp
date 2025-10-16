<%-- 
    Document   : addproduct
    Created on : 2022年5月10日, 下午3:31:44
    Author     : himso
--%>
<%@ page import="uts.isd.model.Product" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/demo.css">
   
        <title> SP Page</title>
    </head><!-- comment -->
    <body>
        <%
            String existErr = (String) session.getAttribute("existErr");
            String pidErr = (String) session.getAttribute("pidErr");
            String nameErr = (String) session.getAttribute("nameErr");
            String typeErr = (String) session.getAttribute("typeErr");
            String priceErr = (String) session.getAttribute("priceErr");
            String quaErr = (String) session.getAttribute("quaErr");
            
        %>
        <h1>Add Product<span> <%=(existErr != null ? existErr : "")%></span></h1>
        <form method="post" action="${pageContext.request.contextPath}/AddProductServlet" >
             <table id="form_table">
                 <tr><td> Product ID:</td><td><input type="text" placeholder="<%=(pidErr != null ? pidErr : "Enter product ID")%>" name="product_ID" required></td></tr>
                 <tr><td> Product Name:</td><td><input type="text" placeholder="<%=(nameErr != null ? nameErr : "Enter product Name")%>" name="product_name" required></td></tr>
                 <tr><td>Product Type:</td>
                   <td> 
                         <select name="product_type" id="product_type" >
                             <option value="Software">Software</option><!-- comment -->
                             <option value="Computer">Computer</option><!-- comment -->
                             <option value="Other">Other</option><!-- comment -->
                         </select>
                      </td>
                 <tr><td>Product Price</td><td> <input type="number" placeholder="<%=(priceErr != null ? priceErr : "Enter product price")%>" name="product_price" required></td></tr>
                 <tr><td> Product Quantity:</td><td><input type="text" placeholder="<%=(quaErr != null ? quaErr : "Enter product quantity")%>" name="product_quantity" required></td></tr>
        
                 <div>
                      <a href= "productmain.jsp" class="button"> Main </a>
                       <input class="button" type="submit" value="Create">
                 </div>
             
             
             </table>
                 
                    

  
 
  
 
  
        </form>
 
    </body>
</html>
