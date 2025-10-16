package uts.isd.model.dao;

import java.sql.*;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import uts.isd.model.User;

public class UserDAO
{
    private static Connection conn;
    private static PreparedStatement ps;
    private static ResultSet rs;
    
    /**
     * Check if the email already exists in the database
     * @param email
     * @return 
     */
    public static boolean isExistEmail(String email)
    {
        boolean exist = false;
        try{
            conn = DBUtil.getConnection();
            String sql = "SELECT EMAIL FROM USERS U WHERE EMAIL = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            rs = ps.executeQuery();
            if(rs.next())
                exist = true;
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }
        return exist;
    }
    
    
    
    /**
     * Check if the phone already exists in the database
     * @param phone
     * @return 
     */
    public static boolean isExistPhone(String phone)
    {
        boolean exist = false;
        try{
            conn = DBUtil.getConnection();
            String sql = "SELECT EMAIL FROM USERS U WHERE PHONE = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, phone);
            rs = ps.executeQuery();
            if(rs.next())
                exist = true;
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }
        return exist;
    }
    /**
     * Update a user email by userId
     * @param userId
     * @param email new email address
     */
    public static void updateEmail(int userId, String email)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "UPDATE USERS SET EMAIL = ? WHERE USER_ID = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }           
    }
    
    /**
     * Update the first name of a user by userId
     * @param userId
     * @param fName new first name
     */
    public static void updateFisrtName(int userId, String fName)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "UPDATE USERS SET FIRST_NAME = ? WHERE USER_ID = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, fName);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }           
    }
    
    /**
     * Update the last name of a user by userId
     * @param userId
     * @param lName new last name
     */
    public static void updateLastName(int userId, String lName)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "UPDATE USERS SET LAST_NAME = ? WHERE USER_ID = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, lName);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }           
    }    
    
    /**
     * Update the password of a user by userId
     * @param userId
     * @param password new password
     */
    public static void updatePassword(int userId, String password)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "UPDATE USERS SET PASSWORD = ? WHERE USER_ID = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, password);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }           
    }
    
    /**
     * Update the phone of a user by userId
     * @param userId
     * @param phone new phone number
     */
    public static void updatePhone(int userId, String phone)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "UPDATE USERS SET PHONE = ? WHERE USER_ID = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, phone);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }           
    }
    
    /**
     *  Update the DOB of a user by userId
     * @param userId
     * @param dob new date
     */
    public static void updateDOB(int userId, Date dob)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "UPDATE USERS SET DOB = ? WHERE USER_ID = ?";
            ps = conn.prepareStatement(sql);
            ps.setDate(1, dob);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }           
    }    
    
    /**
     * Update the gender of a user by userId
     * @param userId
     * @param gender new gender
     */
    public static void updateGender(int userId, String gender)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "UPDATE USERS SET GENDER = ? WHERE USER_ID = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, gender);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }           
    }    
    
    /**
     * Update the activate status of a user by userId
     * @param userId
     * @param f status: true or false
     */
    public static void updateActivate(int userId, boolean f)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "UPDATE USERS SET ACTIVATE = ? WHERE USER_ID = ?";
            ps = conn.prepareStatement(sql);
            ps.setBoolean(1, f);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }           
    }    
    /**
     * Update a user status by userId
     * @param userId
     * @param statusType 
     */
    public static void updateStatus(int userId, int statusType)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "UPDATE USERS SET STATUS_TYPE = ? WHERE USER_ID = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, statusType);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }           
    } 
    
    /**
     * Get a userId by email
     * @param email
     * @return 
     */
    public static int getUserID(String email)
    {
        int id = -1;
        try{
            conn = DBUtil.getConnection();
            String sql = "SELECT USER_ID FROM USERS U WHERE EMAIL = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            rs = ps.executeQuery();
            if(rs.next())
                id = rs.getInt("USER_ID");
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }     
        return id;
    }
    
    /**
     * Get a userId by email and password
     * @param email
     * @return 
     */
    public static int getUserID(String email, String password)
    {
        int id = -1;
        try{
            conn = DBUtil.getConnection();
            String sql = "SELECT USER_ID FROM USERS U WHERE EMAIL = ? and PASSWORD = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            rs = ps.executeQuery();
            if(rs.next())
                id = rs.getInt("USER_ID");
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }     
        return id;
    }
    
    /**
     * Delete a User by userId
     * @param id userId
     */
    public static void deleteUser(int id)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "DELETE FROM USERS WHERE USER_ID = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }     
    }
    /**
     * Add a user
     * @param email
     * @param fName
     * @param lName
     * @param password
     * @param createdBy
     * @param dob
     * @param gender
     * @param phone 
     */
    public static void addUser (String email, String fName, String lName, String password, String createdBy, Date dob, String gender, String phone)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO USERS(EMAIL, FIRST_NAME, LAST_NAME, PASSWORD, CREATED_BY, CREATED_DATE, DOB, STATUS_TYPE, GENDER, PHONE) " +
                         "VALUES(?, ?, ?, ?, ?, CURRENT_TIMESTAMP, ?, 10, ?, ?)";
            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, fName);
            ps.setString(3, lName);
            ps.setString(4, password);
            ps.setString(5, createdBy);
            ps.setDate(6, dob);
            ps.setString(7, gender);
            ps.setString(8, phone);            
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(UserDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }        
    }
}
