package uts.isd.controller.paymentManagement;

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

import uts.isd.model.Payment;
import uts.isd.controller.PaymentValidator;
import uts.isd.model.dao.PaymentDAO;

public class SearchPaymentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String findID = request.getParameter("findPaymentID");
        String findDate = request.getParameter("findPaymentDate");
        PaymentValidator validator = new PaymentValidator();
        Payment p = null;
        session.setAttribute("searchPayment", null);
        String dos = request.getParameter("paymentdo");
        if (dos == null || dos.equals("")) {
			dos = "view";
	}
        
        if (dos.equals("view")) {
        
                    try {
                        p = PaymentDAO.findPayment(Integer.parseInt(findID), validator.StringToDate(findDate));
                        if(p == null)
                            request.getRequestDispatcher("searchPayment.jsp").include(request,response);
                        else {
                            session.setAttribute("searchPayment", p);
                            request.getRequestDispatcher("searchPayment.jsp").include(request, response);
                        }
                    } catch (NumberFormatException | SQLException ex) {
                        Logger.getLogger(SearchPaymentServlet.class.getName()).log(Level.SEVERE, null, ex);
                        request.getRequestDispatcher("searchPayment.jsp").include(request, response);
                    }
        }
	if (dos.equals("del")) {
            String ids = request.getParameter("id");
            int id = Integer.parseInt(ids);
            try {
                System.out.println("<script>alert('Successfully deleted!');window.location='SearchPaymentServlet?do=view';</script>");
                PaymentDAO.deletePayment(id);
            } catch (SQLException ex) {
                Logger.getLogger(SearchPaymentServlet.class.getName()).log(Level.SEVERE, null, ex);
            }
            response.sendRedirect("searchPayment.jsp");
        }
        
        if (dos.equals("editbefore")) {
            String ids = request.getParameter("id");
            int id = Integer.parseInt(ids);
            p = null;
            try {
                p = PaymentDAO.findPayment(id);
            } catch (SQLException ex) {
                Logger.getLogger(SearchPaymentServlet.class.getName()).log(Level.SEVERE, null, ex);
            }
            session.setAttribute("editPayment", p);
            response.sendRedirect("editPaymentDetails.jsp");
	}
        
        if (dos.equals("submit")) {
            String ids = request.getParameter("id");
            int id = Integer.parseInt(ids);
            try {
                PaymentDAO.submitPayment(id);
            } catch (SQLException ex) {
                Logger.getLogger(SearchPaymentServlet.class.getName()).log(Level.SEVERE, null, ex);
            }
            response.sendRedirect("searchPayment.jsp");
	}
    }
}