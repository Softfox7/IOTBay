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

public class CreatePaymentServlet extends HttpServlet{
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        PaymentValidator validator = new PaymentValidator();
        String paymentID = request.getParameter("paymentID");
        String paymentMethod = request.getParameter("paymentMethod");
        java.sql.Date paymentDate = new java.sql.Date(new java.util.Date().getTime());
        String paymentAmount = request.getParameter("paymentAmount");
        String cardNumber = request.getParameter("cardNumber");
        String cvvNumber = request.getParameter("cvvNumber");
        String expiryDate = request.getParameter("expiryDate");
        String paymentStatus = "Waiting";
        String orderID = request.getParameter("orderID");
        validator.clear(session);
        
        if(!validator.validatePaymentID(paymentID)){
            session.setAttribute("paymentIdErr", "Error: Payment ID format is incorrect (Please enter a number)");
            request.getRequestDispatcher("createPayment.jsp").include(request, response);
        }else if(!validator.validatePaymentMethod(paymentMethod)) {
            session.setAttribute("paymentMethErr", "Error: Payment Method format is incorrect (Choose one from debit card/credit card)");
            request.getRequestDispatcher("createPayment.jsp").include(request,response);
        }else if(!validator.validatePaymentAmount(paymentAmount)) {
            session.setAttribute("paymentAmountErr", "Error: Payment Amount format is incorrect (Please enter a number)");
            request.getRequestDispatcher("createPayment.jsp").include(request,response);
        }else if(!validator.validateCardNumber(cardNumber)) {
            session.setAttribute("paymentCardNoErr", "Error: Card Number format is incorrect (Please enter 16 numbers)");
            request.getRequestDispatcher("createPayment.jsp").include(request,response);
        }else if(!validator.validateCvvNumber(cvvNumber)) {
            session.setAttribute("paymentCvvErr", "Error: Card CVV Number format is incorrect (Please enter 3 numbers)");
            request.getRequestDispatcher("createPayment.jsp").include(request,response);
        }else if(!validator.validateExpiryDate(expiryDate)) {
            session.setAttribute("paymentExpiryErr", "Error: Card Expiry Date format is incorrect (Format: mm/yy)");
            request.getRequestDispatcher("createPayment.jsp").include(request,response);
        }else if(!validator.validateOrderID(orderID)) {
            session.setAttribute("paymentOrdErr", "Error: Order ID format is incorrect (Please enter a number)");
            request.getRequestDispatcher("createPayment.jsp").include(request,response);
        }else try {
            if(!PaymentDAO.checkPaymentOrder(Integer.parseInt(orderID))) {
                session.setAttribute("paymentOrdErr", "Error: Order ID doesn't exist. Please check the order ID list.");
                request.getRequestDispatcher("createPayment.jsp").include(request,response);
            }else {
                try {
                    Payment exist = PaymentDAO.findPayment(Integer.parseInt(paymentID));
                    if(exist != null) {
                        session.setAttribute("paymentExistErr", "Payment already exists in the Database!");
                        request.getRequestDispatcher("createPayment.jsp").include(request, response);
                    }else {
                        PaymentDAO.addPayment(Integer.parseInt(paymentID), paymentMethod, paymentDate, Double.parseDouble(paymentAmount), Long.parseLong(cardNumber), Integer.parseInt(cvvNumber), expiryDate, paymentStatus, Integer.parseInt(orderID));
                        Payment payment = new Payment(Integer.parseInt(paymentID), paymentMethod, paymentDate, Double.parseDouble(paymentAmount), Long.parseLong(cardNumber), Integer.parseInt(cvvNumber), expiryDate, paymentStatus, Integer.parseInt(orderID));
                        session.setAttribute("payment", payment);
                        session.setAttribute("paymentdo", "view");
                        request.getRequestDispatcher("viewPayment.jsp").include(request, response);
                    }
                } catch (SQLException ex) {
                    Logger.getLogger(CreatePaymentServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(CreatePaymentServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
}
