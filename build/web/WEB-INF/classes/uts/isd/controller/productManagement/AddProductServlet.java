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

public class AddProductServlet extends HttpServlet{
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        ProductValidator validator = new ProductValidator();
        String product_ID = request.getParameter("product_ID");
        String product_name = request.getParameter("product_name");
        String product_type = request.getParameter("product_type");
        String product_price = request.getParameter("product_price");
        String product_quantity = request.getParameter("product_quantity");
        validator.clear(session);
        
        if(!validator.validateProductID(product_ID)){
            session.setAttribute("pidErr", "Error: Product ID format is incorrect (Please enter a number)");
            request.getRequestDispatcher("addproduct.jsp").include(request, response);
        }else if(!validator.validateProductName(product_name)) {
            session.setAttribute("nameErr", "Error: Product Name  is incorrect )");
            request.getRequestDispatcher("addproduct.jsp").include(request,response);
        }else if(!validator.validateProductType(product_type)) {
            session.setAttribute("typeErr", "Error: Product type is incorrect (Choose one from Software/Computer/Electronics)");
            request.getRequestDispatcher("addproduct.jsp").include(request,response);
            }else if(!validator.validateProductQuantity(product_quantity)) {
            session.setAttribute("quaErr", "Error: Product quantity  is incorrect (Please enter  number(s))");
            request.getRequestDispatcher("addproduct.jsp").include(request,response);
        
        }else 
            
                try {
                    Product exist = ProductDAO.findProduct3(Integer.parseInt(product_ID));
                    if(exist != null) {
                        session.setAttribute("existErr", "Product already exists in the Database!");
                        request.getRequestDispatcher("addproduct.jsp").include(request, response);
                    }else {
                        ProductDAO.addProduct(Integer.parseInt(product_ID), product_name, product_type, Double.parseDouble(product_price),Integer.parseInt(product_quantity));
                        Product product = new Product(Integer.parseInt(product_ID), product_name, product_type, Double.parseDouble(product_price), Integer.parseInt(product_quantity));
                        session.setAttribute("product", product);
                        session.setAttribute("do", "view");
                        request.getRequestDispatcher("productmain.jsp").include(request, response);
                    }
                } catch (SQLException ex) {
                    Logger.getLogger(AddProductServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
            }
     
        }
    



