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

public class SearchProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String findName = request.getParameter("findName");
        String findType = request.getParameter("findType");
        ProductValidator validator = new ProductValidator();
        Product p = null;
        session.setAttribute("searchProduct", null);
        
                    try {
                        p = ProductDAO.findProduct2(findName, findType);
                        if(p == null)
                            request.getRequestDispatcher("searchProduct.jsp").include(request,response);
                        else {
                            session.setAttribute("searchProduct", p);
                            request.getRequestDispatcher("searchProduct.jsp").include(request, response);
                        }
                    } catch (NumberFormatException | SQLException ex) {
                        Logger.getLogger(ViewProductServlet.class.getName()).log(Level.SEVERE, null, ex);
                    }
    }
}
