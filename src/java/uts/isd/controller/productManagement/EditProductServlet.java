package uts.isd.controller.productManagement;

import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import uts.isd.model.Product;
import uts.isd.controller.ProductValidator;
import uts.isd.model.dao.ProductDAO;

public class EditProductServlet extends HttpServlet{
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        ProductValidator validator = new ProductValidator();
        String product_ID = request.getParameter("editProduct_ID");
        String product_name = request.getParameter("editProduct_name");
        String product_type = request.getParameter("editProduct_type");
        String product_price = request.getParameter("editProduct_price");
        String product_quantity = request.getParameter("editProduct_quantity");
        validator.clear(session);
        
        
         if(!validator.validateProductName(product_name)) {
            session.setAttribute("editnameErr", "Error: Product Name  is incorrect )");
            request.getRequestDispatcher("productedit.jsp").include(request,response);
        }else if(!validator.validateProductType(product_type)) {
            session.setAttribute("edittypeErr", "Error: Product type is incorrect (Choose one from Software/Computer/Electronics)");
            request.getRequestDispatcher("productedit.jsp").include(request,response);
        
            }else if(!validator.validateProductQuantity(product_quantity)) {
            session.setAttribute("editquaErr", "Error: Product quantity  is incorrect (Please enter  number(s))");
            request.getRequestDispatcher("productedit.jsp").include(request,response);
        }else {
            
                Product product = new Product(Integer.parseInt(product_ID), product_name, product_type, Double.parseDouble(product_price), Integer.parseInt(product_quantity));
                try {
                    session.setAttribute("editProduct", product);
                    ProductDAO.updateProduct(Integer.parseInt(product_ID), product_name, product_type, Double.parseDouble(product_price), Integer.parseInt(product_quantity));
                    session.setAttribute("updated", "Update was successful! You can press 'Cancel' if you don't want to update anything else.");
                    session.setAttribute("do", "view");
                    request.getRequestDispatcher("productedit.jsp").include(request, response);
                } catch (SQLException ex) {
                    Logger.getLogger(EditProductServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
            }
        }  {
           
        }
    }

