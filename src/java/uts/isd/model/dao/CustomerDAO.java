package uts.isd.model.dao;

import java.sql.*;
import java.util.LinkedList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import uts.isd.model.Customer;
import uts.isd.model.User;

public class CustomerDAO {
    private static Connection conn;
    private static PreparedStatement ps;
    private static ResultSet rs;

    /**
     * Get information of all customers from database
     * @return cutsomers Customers List
     */
    public static List<User> getAll()
    {
        List<User> customers = new LinkedList<>();
        try{
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM USERS U INNER JOIN CUSTOMERS C ON U.USER_ID = C.USER_ID";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            while(rs.next())
                customers.add(createCustomer(rs));
        } catch(SQLException ex){
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }
        return customers;
    }
    
    /**
     * Add a Customer by userId
     * @param userId 
     */
    public static void addCustomer(int userId)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO CUSTOMERS (USER_ID) " +
                         "VALUES(?)";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }           
    }
    
    /**
     * Get a customer by customerId
     * @param customerId
     * @return 
     */
    public static Customer getCustomer(int customerId)
    {
        Customer customer = null;
        try{
            conn = DBUtil.getConnection();
            String sql = "select * from " +
                        "(SELECT * FROM CUSTOMERS WHERE CUSTOMER_ID = ?) C " +
                        "INNER JOIN USERS U ON U.USER_ID = C.USER_ID";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, customerId);
            rs = ps.executeQuery();
            if(rs.next())
                customer = createCustomer(rs);
        } catch(SQLException ex){
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }
        return customer;
    }
    /**
     * Get user by user Id
     * @param userId
     * @return 
     */
    public static Customer getCustomerU(int userId)
    {
        Customer customer = null;
        try{
            conn = DBUtil.getConnection();
            String sql = "select * from " +
                        "(SELECT * FROM CUSTOMERS WHERE USER_ID = ?) C " +
                        "INNER JOIN USERS U ON U.USER_ID = C.USER_ID";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            rs = ps.executeQuery();
            if(rs.next())
                customer = createCustomer(rs);
        } catch(SQLException ex){
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }
        return customer;
    }    
    
    /**
     * Get customers by their full name
     * @param fName
     * @param lName
     * @return 
     */
    public static List<User> getCustomer(String fName, String lName)
    {
        List<User> customers = new LinkedList<>();
        try{
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM (SELECT * FROM USERS WHERE FIRST_NAME = ? and LAST_NAME = ?) U " + 
                         "INNER JOIN CUSTOMERS C ON U.USER_ID = C.USER_ID";
            ps = conn.prepareStatement(sql);
            ps.setString(1, fName);
            ps.setString(2, lName);
            rs = ps.executeQuery();
            while(rs.next())
                customers.add(createCustomer(rs));
        } catch(SQLException ex){
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }        
        return customers;
    }
    
    /**
     * Get a customer by phone
     * @param phone
     * @return 
     */
    public static Customer getCustomer(String phone)
    {
        Customer customer = null;
        try{
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM (SELECT * FROM USERS WHERE PHONE = ?) U " + 
                         "INNER JOIN CUSTOMERS C ON U.USER_ID = C.USER_ID";
            ps = conn.prepareStatement(sql);
            ps.setString(1, phone);
            rs = ps.executeQuery();
            if(rs.next())
                customer = createCustomer(rs);
        } catch(SQLException ex){
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }
        return customer;
    }
    
    /**
     * Create a customer object and fill it with attributes
     * @param rs
     * @return
     * @throws SQLException 
     */
    private static Customer createCustomer(ResultSet rs) throws SQLException
    {
        Customer customer = new Customer();
        int userId = rs.getInt("USER_ID");
        customer.setId(userId);
        customer.setfName(rs.getString("FIRST_NAME"));
        customer.setlName(rs.getString("LAST_NAME"));
        customer.setEmail(rs.getString("EMAIL"));
        customer.setPassword(rs.getString("PASSWORD"));
        customer.setPhone(rs.getString("PHONE"));
        customer.setCreatedBy(rs.getString("CREATED_BY"));
        customer.setCreatedDate(rs.getTimestamp("CREATED_DATE"));
        customer.setDob(rs.getDate("DOB"));
        customer.setGender(rs.getString("GENDER"));
        customer.setStatus(StatusDAO.getUserStatus(userId));
        customer.setActivate(rs.getBoolean("ACTIVATE"));
        customer.setCustomerId(rs.getInt("CUSTOMER_ID"));
        customer.setLogs(LogDAO.getUserLogs(userId));
        return customer;
    }
}