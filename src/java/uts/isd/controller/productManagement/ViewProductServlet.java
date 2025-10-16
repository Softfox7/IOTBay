package uts.isd.controller.productManagement;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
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

public class ViewProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String dos = request.getParameter("do");
        if (dos == null || dos.equals("")) {
			dos = "view";
	}
        
        if (dos.equals("view")) {
                try{
                  
                    ArrayList<Product> temp2 = ProductDAO.fetchProduct();
                    session.setAttribute("products", temp2);
                    response.sendRedirect("productmain.jsp");
                } catch (SQLException ex) {
                Logger.getLogger(ViewProductServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
        }
        
	if (dos.equals("del")) {
            String ids = request.getParameter("id");
            int id = Integer.parseInt(ids);
            try {
                System.out.println("<script>alert('Successfully deleted!');window.location='ViewProductServlet?do=view';</script>");
                ProductDAO.deleteProduct(id);
            } catch (SQLException ex) {
                Logger.getLogger(ViewProductServlet.class.getName()).log(Level.SEVERE, null, ex);
            }
            response.sendRedirect("productmain.jsp");
        }
        
        if (dos.equals("editp")) {
            String ids = request.getParameter("id");
            int id = Integer.parseInt(ids);
            Product p = null;
            try {
                p = ProductDAO.findProduct3(id);
            } catch (SQLException ex) {
                Logger.getLogger(ViewProductServlet.class.getName()).log(Level.SEVERE, null, ex);
            }
            session.setAttribute("editProduct", p);
            response.sendRedirect("productedit.jsp");
	}

        
      
	}
    }

