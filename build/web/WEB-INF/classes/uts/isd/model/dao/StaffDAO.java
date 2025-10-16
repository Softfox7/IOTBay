package uts.isd.model.dao;

import java.sql.*;
import java.util.LinkedList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import uts.isd.model.Staff;
import uts.isd.model.User;


public class StaffDAO 
{
    private static Connection conn;
    private static PreparedStatement ps;
    private static ResultSet rs;
    /**
     * Get information of all staffs from database
     * @return staffs 
     */
    public static List<User> getAll()
    {
        List<User> staffs = new LinkedList<>();
        try{
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM USERS U INNER JOIN STAFFS S ON U.USER_ID = S.USER_ID";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            while(rs.next())
                staffs.add(createStaff(rs));
        } catch(SQLException ex){
            Logger.getLogger(StaffDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }
        return staffs;
    }
    /**
     * Get staff information by id
     * @param staffId
     * @return 
     */
    public static Staff getStaff(int staffId)
    {
        Staff staff = null;
        try{
            conn = DBUtil.getConnection();
            String sql = "select * from "+
                        "(SELECT * FROM STAFFS WHERE STAFF_ID = ?) S " +
                        "INNER JOIN USERS U ON U.USER_ID = S.USER_ID";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, staffId);
            rs = ps.executeQuery();
            if(rs.next())
                staff = createStaff(rs);
        } catch(SQLException ex){
            Logger.getLogger(StaffDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }
        return staff;
    }
    /**
     * Get staff by user Id
     * @param userId
     * @return 
     */
    public static Staff getStaffU(int userId)
    {
        Staff staff = null;
        try{
            conn = DBUtil.getConnection();
            String sql = "select * from "+
                        "(SELECT * FROM STAFFS WHERE USER_ID = ?) S " +
                        "INNER JOIN USERS U ON U.USER_ID = S.USER_ID";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            rs = ps.executeQuery();
            if(rs.next())
                staff = createStaff(rs);
        } catch(SQLException ex){
            Logger.getLogger(StaffDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }
        return staff;        
    }
    
    /**
     * Determine if the user is a staffer by the user ID
     * @param userId
     * @return 
     */
    public static boolean isStaff(int userId)
    {
        boolean f = false;
        try{
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM STAFFS WHERE USER_ID = ? "; 
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            rs = ps.executeQuery();
            if(rs.next())
                f = true;
        } catch(SQLException ex){
            Logger.getLogger(StaffDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }
        return f;        
    }
    /**
     * Get staff information by phone
     * @param phone
     * @return 
     */
    public static Staff getStaff(String phone)
    {
        Staff staff = null;
        try{
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM (SELECT * FROM USERS WHERE PHONE = ?) U " + 
                         "INNER JOIN STAFFS S ON U.USER_ID = S.USER_ID";
            ps = conn.prepareStatement(sql);
            ps.setString(1, phone);
            rs = ps.executeQuery();
            if(rs.next())
                staff = createStaff(rs);
        } catch(SQLException ex){
            Logger.getLogger(StaffDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }
        return staff;
    }
    
    /**
     * Get staff information by full name
     * @param fName
     * @param lName
     * @return 
     */
    public static List<User> getStaff(String fName, String lName)
    {
        List<User> staffs = new LinkedList<>();
        try{
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM (SELECT * FROM USERS WHERE FIRST_NAME = ? and LAST_NAME = ?) U " + 
                         "INNER JOIN STAFFS S ON U.USER_ID = S.USER_ID";
            ps = conn.prepareStatement(sql);
            ps.setString(1, fName);
            ps.setString(2, lName);
            rs = ps.executeQuery();
            while(rs.next())
                staffs.add(createStaff(rs));
        } catch (SQLException ex) {
                    Logger.getLogger(StaffDAO.class.getName()).log(Level.SEVERE, null, ex);
       }
        finally{
            DBUtil.close(conn, ps, rs);
        }        
        return staffs;
    }
    
    /**
     * Update a staff's permission level by staffId
     * @param staffId
     * @param pLevel 
     */
    public static void updateLevel(int staffId, int pLevel)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "UPDATE STAFFS SET PERMISSION_LEVEL = ? WHERE STAFF_ID = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, pLevel);
            ps.setInt(2, staffId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(StaffDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }           
    }
    
    /**
     * Add a staff
     * @param userId
     * @param preLevel 
     */
    public static void addStaff(int userId, int preLevel)
    {
        try{
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO STAFFS (PERMISSION_LEVEL, USER_ID) " +
                         "VALUES(?, ?)";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, preLevel);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(StaffDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }           
    }
    
    /**
     * Create a staff object and fill it with attributes
     * @param rs
     * @return
     * @throws SQLException 
     */
    private static Staff createStaff(ResultSet rs) throws SQLException
    {
        Staff staff = new Staff();
        int userId = rs.getInt("USER_ID");
        staff.setId(userId);
        staff.setfName(rs.getString("FIRST_NAME"));
        staff.setlName(rs.getString("LAST_NAME"));
        staff.setEmail(rs.getString("EMAIL"));
        staff.setPassword(rs.getString("PASSWORD"));
        staff.setPhone(rs.getString("PHONE"));
        staff.setCreatedBy(rs.getString("CREATED_BY"));
        staff.setCreatedDate(rs.getTimestamp("CREATED_DATE"));
        staff.setDob(rs.getDate("DOB"));
        staff.setGender(rs.getString("GENDER"));
        staff.setStatus(StatusDAO.getUserStatus(userId));
        staff.setActivate(rs.getBoolean("ACTIVATE"));
        staff.setStaffId(rs.getInt("STAFF_ID"));
        staff.setPermissionLevel(rs.getInt("PERMISSION_LEVEL"));
        staff.setLogs(LogDAO.getUserLogs(userId));
        return staff;
    }
}
