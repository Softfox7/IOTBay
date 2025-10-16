package uts.isd.controller.userManagement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Date;
import java.util.LinkedList;
import java.util.List;
import uts.isd.controller.Validator;
import uts.isd.model.Customer;
import uts.isd.model.Staff;
import uts.isd.model.dao.StaffDAO;
import uts.isd.model.User;
import uts.isd.model.dao.CustomerDAO;
import uts.isd.model.dao.DBUtil;
import uts.isd.model.dao.UserDAO;

@WebServlet("/userManagement/*")
public class UserManagementServlet extends HttpServlet
{
    @Override
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        HttpSession session = request.getSession(false);
        /*
            Using getServletPath() directly won't get the full path information, so getting the request
            path first and then removing the root path of the project will get the servlet path correctly
        */        
        String servletPath = request.getRequestURI().substring(request.getContextPath().length());
         if(session != null && session.getAttribute("staff") != null)
        {
            //Reducing the number of classes using the template method design pattern
            if("/userManagement/list".equals(servletPath))
                doList(request, response);  
            else if("/userManagement/search".equals(servletPath))
                doSearch(request, response);
            else if("/userManagement/create".equals(servletPath))
                doCreate(request, response);
            else if("/userManagement/delete".equals(servletPath))
                doDelete2(request, response);
            else if("/userManagement/edit".equals(servletPath))
                doEdit(request, response);
            else if("/userManagement/update".equals(servletPath))
                doUpdate(request, response);
        }
        //If the user accesses this page directly without logging in, page will be redirected to the index page.
        else
            response.sendRedirect(request.getContextPath());
    }
    /**
     * Get all the user information from the database and jump to jsp for showing the list
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException 
     */
    private void doList(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
            String f = request.getParameter("f");
            if("s".equals(f))
            {
                List<User> staffs = StaffDAO.getAll();
                request.setAttribute("staffs", staffs);
            }
            else if("c".equals(f))
            {   
                List<User> customers = CustomerDAO.getAll();
                request.setAttribute("customers", customers);
            }
            else
                return;
            request.getRequestDispatcher("/userManagement_list.jsp").forward(request, response);
    }
    /**
     * Search for customers or employees by name or ID or mobile 
     * Returns an error message if the corresponding user is not found
     * or the information entered is illegal
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException 
     */
    private void doSearch(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        String f = request.getParameter("f");
        //Detect if the user to be searched is a custome
        boolean isCustomer = "c".equals(f);
        //Used to check if the information entered is correct
        Validator validator = new Validator();
        //Save all user objects to the list
        List<User> users = new LinkedList<>(); 
        //Get search type
        String searchType = request.getParameter("sType");
        if("ID".equals(searchType))
        {
            String id = request.getParameter("searchText");
            if(validator.validateID(id))
            {
                if(isCustomer)
                {
                    Customer customer = CustomerDAO.getCustomer(Integer.parseInt(id));
                    if(customer == null)
                        request.setAttribute("customerNotFound", "The customer does not exist");
                    else
                    {
                        users.add(customer);
                        request.setAttribute("customers", users);
                    }
                }
                else
                {
                    Staff staff = StaffDAO.getStaff(Integer.parseInt(id));
                    if(staff == null)
                        request.setAttribute("staffNotFound", "The staff does not exist");
                    else
                    {
                        users.add(staff);
                        request.setAttribute("staffs", users);
                    }
                }
            }
            else
            {
                if(isCustomer)
                    request.setAttribute("customerSearchError", "idError");
                else
                    request.setAttribute("staffSearchError", "idError");
            }
        }
        else if("Name".equals(searchType))
        {
                String name = request.getParameter("searchText");
                //Simple name detection
                if(name.contains(" "))
                {
                    String[] names = name.split("\\s+");
                    if(isCustomer)
                    {
                        users = CustomerDAO.getCustomer(names[0], names[1]);
                        if(users.isEmpty())
                            request.setAttribute("customerNotFound", "The customer does not exist");
                        else
                            request.setAttribute("customers", users); 
                    }
                    else
                    {
                        users = StaffDAO.getStaff(names[0], names[1]);
                        if(users.isEmpty())
                            request.setAttribute("staffNotFound", "The staff does not exist");
                        else
                            request.setAttribute("staffs", users); 
                    }
                }
                else
                {
                    if(isCustomer)
                        request.setAttribute("customerSearchError", "nameError");
                    else
                        request.setAttribute("staffSearchError", "nameError");
                }                    
            }
            else
            {
                String phone = request.getParameter("searchText");
                if(validator.validatePhone(phone))
                {
                    if(isCustomer)
                    {
                        Customer customer = CustomerDAO.getCustomer(phone);
                        if(customer == null)
                            request.setAttribute("customerNotFound", "The user does not exist");
                        else
                        {
                            users.add(customer);
                            request.setAttribute("customers", users);
                        }
                    } 
                    else
                    {
                        Staff staff = StaffDAO.getStaff(phone);
                        if(staff == null)
                            request.setAttribute("staffNotFound", "The user does not exist");
                        else
                        {
                            users.add(staff);
                            request.setAttribute("staffs", users);
                        }
                    }
                }
                else
                {
                    if(isCustomer)
                        request.setAttribute("customerSearchError", "phoneError");
                    else
                        request.setAttribute("staffSearchError", "phoneError");
                }                     
            }
        request.getRequestDispatcher("/userManagement_list.jsp").forward(request, response);
    }
    
    /**
     * Create a user in the database and return the corresponding error message if the information entered is illegal
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException 
     */
    private void doCreate(HttpServletRequest request, HttpServletResponse response)
       throws ServletException, IOException
   {
        String f = request.getParameter("isStaff");
        boolean isStaff = "y".equals(f);
        String email = request.getParameter("email");
        boolean errorFlag = false;
        List<String> errors = new LinkedList<>();
        Validator validator = new Validator();
        if(!validator.validateEmail(email))
        {
            errors.add("Incorrect email address");
            errorFlag = true;
        }
        else if(UserDAO.isExistEmail(email))
        {
            errors.add("The email has already existed");
            errorFlag = true;
        }
        String phone = request.getParameter("phone");
        if(phone.length() > 16)
        {
            errors.add("Phone number out of length");
            errorFlag = true;
        }
        else if(!validator.validatePhone(phone))
        {
            errors.add("Incorrect Phone number");
            errorFlag = true;
        }
        else if(UserDAO.isExistPhone(phone))
        {
            errors.add("The phone has already existed");
            errorFlag = true;
        }
        String fName = request.getParameter("fName");
        if(fName.length() > 25)
        {
            errors.add("First Name out of length");
            errorFlag = true;
        }
        String lName = request.getParameter("lName");
        if(lName.length() > 25)
        {
            errors.add("Last Name out of length");
            errorFlag = true;
        }
        String password = request.getParameter("password");
        if(password.length() > 16)
        {
            errors.add("Password out of length");
            errorFlag = true;
        }        
        Date date = DBUtil.toDate(request.getParameter("dob"));
        String gender = request.getParameter("gender");
        if(errorFlag)
            request.setAttribute("errors", errors);
        else
        {
            if(isStaff)
            {
                UserDAO.addUser(email, fName, lName, password, "Staff", date, gender, phone);
                StaffDAO.addStaff(UserDAO.getUserID(email), Integer.parseInt(request.getParameter("pLevel")));
            }
            else
            {
                UserDAO.addUser(email, fName, lName, password, "Staff", date, gender, phone);
                CustomerDAO.addCustomer(UserDAO.getUserID(email));
            }
            request.setAttribute("prompt", "Created successfully");
        }
        request.getRequestDispatcher("/userManagement_create.jsp").forward(request, response);
   }
    
    /**
     * Delete a user from the database
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException 
     */
    private void doDelete2(HttpServletRequest request, HttpServletResponse response)
       throws ServletException, IOException
   {
       int userId = Integer.parseInt(request.getParameter("userId"));
       UserDAO.deleteUser(userId);
       /*
       HttpSession session = request.getSession();
       User user = (User)session.getAttribute("user");
       if(user.getId() == userId)
           response.sendRedirect("logout.jsp");
       else*/
       request.getRequestDispatcher("/userManagement/list?f=c").forward(request, response);
   }
    
    /**
     * The request information for the page is determined by the type of user, 
     * the method is not editing the user, but rather determining the content of the information to be displayed on the edit page.
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException 
     */
    private void doEdit(HttpServletRequest request, HttpServletResponse response)
       throws ServletException, IOException
   {
       String f2 = request.getParameter("f2");
       boolean isCustomer = "c".equals(f2);
       if(isCustomer)
        {
            Customer customer = CustomerDAO.getCustomer(Integer.parseInt(request.getParameter("customerId")));
            request.setAttribute("customer", customer);
        }
        else
        {
            Staff staff = StaffDAO.getStaff(Integer.parseInt(request.getParameter("staffId")));
            request.setAttribute("staff", staff);
        }
        request.getRequestDispatcher("/userManagement_detail.jsp").forward(request, response);
    }
    /**
     * Update the corresponding user information from the database
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException 
     */
    private void doUpdate(HttpServletRequest request, HttpServletResponse response)
       throws ServletException, IOException
   {
       String f = request.getParameter("f");
       //Get user type
       boolean isCustomer = "c".equals(f);
       //Get user Id
       int userId = Integer.parseInt(request.getParameter("userId"));
       //Create a boolean array that will be used later to detect which information needs to be updated
       boolean isUpdate[] = new boolean[8];
       boolean updateFlag = false;
       boolean errorFlag = false;
       List<String> errors = new LinkedList<>();
       String email = null;
       String fName = null;
       String lName = null;
       String password = null;
       String phone = null;
       Validator validator = new Validator();
       if("y".equals(request.getParameter("nEmail")))
       {
            email = request.getParameter("email");
            updateFlag = true;
            if(!validator.validateEmail(email))
            {
                errors.add("Incorrect email address");
                errorFlag = true;
            }
            else if(UserDAO.isExistEmail(email))
            {
                errors.add("The email has already existed");
                errorFlag = true;
            }
            else
                isUpdate[0] = true;  
       }
       if("y".equals(request.getParameter("nFName")))
       {
            fName = request.getParameter("fName");
            updateFlag = true;
            if(fName.length() > 25)
            {
                errors.add("First Name out of length");
                errorFlag = true;
            }
            else
                isUpdate[1] = true;            
       }
       if("y".equals(request.getParameter("nLName")))
       {
            lName = request.getParameter("lName");
            updateFlag = true;
            if(lName.length() > 25)
            {
                errors.add("Last Name out of length");
                errorFlag = true;
            } 
            else
                isUpdate[2] = true;
       }
       if("y".equals(request.getParameter("nPassword")))
       {
            password = request.getParameter("password");
            updateFlag = true;
            if(password.length() > 16)
            {
                errors.add("Password out of length");
                errorFlag = true;
             }   
            else
                isUpdate[3] = true;
       }
       if("y".equals(request.getParameter("nDOB")))
       {
           updateFlag = true;
           isUpdate[4] = true;
       }
       if("y".equals(request.getParameter("nGender")))
       {    
           updateFlag = true;
           isUpdate[5] = true;
       }
       if("y".equals(request.getParameter("nPhone")))
       {
                phone = request.getParameter("phone");
                updateFlag = true;                
                if(phone.length() > 16)
                {
                    errors.add("Phone number out of length");
                    errorFlag = true;
                }
                else if(!validator.validatePhone(phone))
                {
                    errors.add("Incorrect Phone number");
                    errorFlag = true;
                }
                else if(UserDAO.isExistPhone(phone))
                {
                    errors.add("The phone has already existed");
                    errorFlag = true;
                }
                else
                    isUpdate[6] = true;
       }
       if("y".equals(request.getParameter("nActivate")))
       {
           updateFlag = true;
           isUpdate[7] = true;
       }
       for(int i = 0; i < isUpdate.length; i++)
       {
            if(isUpdate[i] && !errorFlag)
            {    
                switch(i){ 
                    case 0: UserDAO.updateEmail(userId, email);
                            break;
                    case 1: UserDAO.updateFisrtName(userId, fName);
                            break;
                    case 2: UserDAO.updateLastName(userId, lName);
                            break;
                    case 3: UserDAO.updatePassword(userId, password);
                            break;
                    case 4: UserDAO.updateDOB(userId, DBUtil.toDate(request.getParameter("dob")));
                            break;
                    case 5: UserDAO.updateGender(userId, request.getParameter("gender"));
                            break;
                    case 6: UserDAO.updatePhone(userId, phone);
                            break;
                    case 7: boolean a = request.getParameter("activate").equals("Yes");
                            UserDAO.updateActivate(userId, a);
                            break;
                    default: break;
                }    
           }
       }
       if(!isCustomer)
       {
            if("y".equals(request.getParameter("nLevel")))
            {
                updateFlag = true;
                StaffDAO.updateLevel(Integer.parseInt(request.getParameter("staffId")), Integer.parseInt(request.getParameter("pLevel")));
            }           
       }
       if(!updateFlag)
       {
            errors.add("Please select and enter the content you want to update");
            errorFlag = true;
       }
       if(errorFlag)
            request.setAttribute("errors", errors);
       else         
            request.setAttribute("success", "Update successfully");
       request.getRequestDispatcher("/userManagement_edit.jsp").forward(request, response);
   }    
}
