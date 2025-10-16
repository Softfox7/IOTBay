package uts.isd.controller;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.util.LinkedList;
import java.util.List;
import uts.isd.model.Customer;
import uts.isd.model.Staff;
import uts.isd.model.dao.StaffDAO;
import uts.isd.model.User;
import uts.isd.model.dao.CustomerDAO;
import uts.isd.model.dao.DBUtil;
import uts.isd.model.dao.LogDAO;
import uts.isd.model.dao.UserDAO;

@WebServlet("/login")
public class LoginServlet extends HttpServlet{
        @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = UserDAO.getUserID(request.getParameter("email"), request.getParameter("password"));
        HttpSession session = request.getSession();
        if(id == -1)
        {
            request.setAttribute("error", "Email or password error");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
        else
        {
            if(StaffDAO.isStaff(id))
                session.setAttribute("staff", StaffDAO.getStaffU(id));
            else
                session.setAttribute("customer", CustomerDAO.getCustomerU(id));
            LogDAO.createUserLog(id, 300);
            UserDAO.updateStatus(id, 11);
            response.sendRedirect("main.jsp");
        }
        }
    
    
}
