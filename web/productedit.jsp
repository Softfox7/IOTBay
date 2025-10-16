<%@page import="uts.isd.model.Product"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/demo.css">
        <script type="text/javascript" src="js/script.js"></script>
        <title>Edit Product Page</title>
        <style>
            .message{
            color:greenyellow;
            font-size: 50%;
            font-family: "Arial";
            }
        </style>
    </head>
    <body onload="startTime()">
        <div><span class="time" id="time" ></span></div>
        <%
            String updated = (String) session.getAttribute("updated");
            String pidErr2 = (String) session.getAttribute("editpidErr");
            String nameErr2 = (String) session.getAttribute("editnameErr");
            String typeErr2 = (String) session.getAttribute("edittypeErr");
            String priceErr2 = (String) session.getAttribute("editpriceErr");
            String quaErr2 = (String) session.getAttribute("editquaErr");
            
        %>
        <h1>Edit Product<span class ="message"> <%=(updated != null ? updated : "")%></span></h1>
        <form method="post" action="EditProductServlet">
            <table id="form_table">
                <tr><td>Product ID:</td><td><input type="text" style="width:400px" name="editProduct_ID" value="${editProduct.product_ID}" readonly></td></tr>
                <tr><td>Product Name:</td><td><input type="text" style="width:400px"  placeholder="Product Name" name="editProduct_name" value="${editProduct.product_name}" required>  <span class = "message" ><%=(nameErr2 != null ? pidErr2 : "")%></span></td></tr>
                <tr><td>Product Type:</td><td> <select name="editProduct_type" id="editProduct_type"value="${editProduct.product_price}" >
                             <option value="Software">Software</option><!-- comment -->
                             <option value="Computer">Computer</option><!-- comment -->
                             <option value="Other">Other</option><!-- comment -->
                         </select></td></tr>
                <tr><td>Product Price:</td><td><input type="number" style="width:400px" placeholder="Enter product price" name="editProduct_price" value="${editProduct.product_price}"></td></tr>  <span class = "message" ><%=(priceErr2 != null ? priceErr2 : "")%></span></td></tr>
                <tr><td>Product Quantity:</td><td><input type="text" style="width:400px" placeholder="Enter quantity" name="editProduct_quantity" value="${editProduct.product_quantity}"></td></tr>  <span class = "message" ><%=(quaErr2 != null ? quaErr2 : "")%></span></td></tr>
                
                <tr><td></td>
                    <td><a href="productmain.jsp" class="button"> Cancel </a>
                        <input class="button" type="submit" value="Update">
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>
