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

public class EditPaymentServlet extends HttpServlet{
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        PaymentValidator validator = new PaymentValidator();
        String paymentID = request.getParameter("editPaymentID");
        String paymentMethod = request.getParameter("editPaymentMethod");
        java.sql.Date paymentDate = new java.sql.Date(new java.util.Date().getTime());
        String paymentAmount = request.getParameter("editPaymentAmount");
        String cardNumber = request.getParameter("editCardNumber");
        String cvvNumber = request.getParameter("editCvvNumber");
        String expiryDate = request.getParameter("editExpiryDate");
        String paymentStatus = "Waiting";
        String orderID = request.getParameter("editOrderID");
        validator.clear(session);
        
        if(!validator.validatePaymentMethod(paymentMethod)) {
            session.setAttribute("paymentEditMethErr", "Error: Payment Method format is incorrect (Choose one from debit card/credit card)");
            request.getRequestDispatcher("editPaymentDetails.jsp").include(request,response);
        }else if(!validator.validatePaymentAmount(paymentAmount)) {
            session.setAttribute("paymentEditAmountErr", "Error: Payment Amount format is incorrect (Please enter a double type)");
            request.getRequestDispatcher("editPaymentDetails.jsp").include(request,response);
        }else if(!validator.validateCardNumber(cardNumber)) {
            session.setAttribute("paymentEditCardNoErr", "Error: Card Number format is incorrect (Please enter 16 numbers)");
            request.getRequestDispatcher("editPaymentDetails.jsp").include(request,response);
        }else if(!validator.validateCvvNumber(cvvNumber)) {
            session.setAttribute("paymentEditCvvErr", "Error: Card CVV Number format is incorrect (Please enter 3 numbers)");
            request.getRequestDispatcher("editPaymentDetails.jsp").include(request,response);
        }else if(!validator.validateExpiryDate(expiryDate)) {
            session.setAttribute("paymentEditExpiryErr", "Error: Card Expiry Date format is incorrect (Format: mm/yy)");
            request.getRequestDispatcher("editPaymentDetails.jsp").include(request,response);
        }else if(!validator.validateOrderID(orderID)) {
            session.setAttribute("paymentEditOrdErr", "Error: Order ID format is incorrect (Please enter a number)");
            request.getRequestDispatcher("editPaymentDetails.jsp").include(request,response);
        }else try {
            if(!PaymentDAO.checkPaymentOrder(Integer.parseInt(orderID))) {
                session.setAttribute("paymentEditOrdErr", "Error: Order ID doesn't exist. Please check the order ID list.");
                request.getRequestDispatcher("editPaymentDetails.jsp").include(request,response);
            }else {
                Payment payment = new Payment(Integer.parseInt(paymentID), paymentMethod, paymentDate, Double.parseDouble(paymentAmount), Long.parseLong(cardNumber), Integer.parseInt(cvvNumber), expiryDate, paymentStatus, Integer.parseInt(orderID));
                try {
                    session.setAttribute("editPayment", payment);
                    PaymentDAO.updatePayment(Integer.parseInt(paymentID), paymentMethod, paymentDate, Double.parseDouble(paymentAmount), Long.parseLong(cardNumber), Integer.parseInt(cvvNumber), expiryDate, paymentStatus, Integer.parseInt(orderID));
                    session.setAttribute("paymentUpdated", "Update was successful! You can press 'Cancel' if you don't want to update anything else.");
                    session.setAttribute("paymentdo", "view");
                    request.getRequestDispatcher("editPaymentDetails.jsp").include(request, response);
                } catch (SQLException ex) {
                    Logger.getLogger(EditPaymentServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(EditPaymentServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
}
