package uts.isd.controller.paymentManagement;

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

import uts.isd.model.Payment;
import uts.isd.model.dao.PaymentDAO;

public class ViewPaymentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String dos = request.getParameter("paymentdo");
        if (dos == null || dos.equals("")) {
			dos = "view";
	}
        
        if (dos.equals("view")) {
                try{
                    ArrayList<Payment> temp = PaymentDAO.fetchWaitingPayments();
                    session.setAttribute("waitingPayments", temp);
                    ArrayList<Payment> temp2 = PaymentDAO.fetchFinishedPayments();
                    session.setAttribute("finishedPayments", temp2);
                    response.sendRedirect("viewPayment.jsp");
                } catch (SQLException ex) {
                    Logger.getLogger(ViewPaymentServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
        }
        
	if (dos.equals("del")) {
            String ids = request.getParameter("id");
            int id = Integer.parseInt(ids);
            try {
                System.out.println("<script>alert('Successfully deleted!');window.location='ViewPaymentServlet?do=view';</script>");
                PaymentDAO.deletePayment(id);
            } catch (SQLException ex) {
                Logger.getLogger(ViewPaymentServlet.class.getName()).log(Level.SEVERE, null, ex);
            }
            response.sendRedirect("viewPayment.jsp");
        }
        
        if (dos.equals("editbefore")) {
            String ids = request.getParameter("id");
            int id = Integer.parseInt(ids);
            Payment p = null;
            try {
                p = PaymentDAO.findPayment(id);
            } catch (SQLException ex) {
                Logger.getLogger(ViewPaymentServlet.class.getName()).log(Level.SEVERE, null, ex);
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
                Logger.getLogger(ViewPaymentServlet.class.getName()).log(Level.SEVERE, null, ex);
            }
            response.sendRedirect("viewPayment.jsp");
	}
    }
}