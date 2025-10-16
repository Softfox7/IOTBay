package uts.isd.model.dao;

import java.sql.*;
import java.util.LinkedList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import uts.isd.model.Log;
public class LogDAO 
{
    private static Connection conn;
    private static PreparedStatement ps;
    private static ResultSet rs;
    
    /**
     * Get logs by userId
     * @param userId
     * @return
     * @throws SQLException 
     */
    public static List<Log> getUserLogs(int userId) throws SQLException
    {
        conn = DBUtil.getConnection();
        List<Log> logs = new LinkedList<>();
        String sql = "SELECT * FROM LOGS WHERE USER_ID = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
        while(rs.next())
            logs.add(createLog(rs));
        return logs;
    }
    /**
     * Create a log object and fill it with attributes
     * @param rs
     * @return
     * @throws SQLException 
     */
    private static Log createLog(ResultSet rs) throws SQLException
    {
        Log log = new Log();
        int logId = rs.getInt("LOG_ID");
        log.setLogId(logId);
        log.setCreatedTime(rs.getTimestamp("CREATED_TIME"));
        log.setDescription(getLogType(logId));
        return log;
    }
    
    public static String getLogType(int logId) throws SQLException
    {
        conn = DBUtil.getConnection();
        String sql = "SELECT DESCRIPTION FROM LOGTYPES LT " + 
                     "INNER JOIN LOGS L ON LT.LOG_TYPE = L.LOG_TYPE " +
                     "WHERE LOG_ID = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, logId);
        ResultSet rs = ps.executeQuery();
        return rs.next() ? rs.getString("DESCRIPTION") : null;
    }
    
    public static void createUserLog(int userId, int logType)
    {
       try{
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO LOGS(CREATED_TIME, LOG_TYPE, USER_ID) " + 
                         "VALUES(CURRENT_TIMESTAMP, ?, ?)";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, logType);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch(SQLException ex){
            Logger.getLogger(LogDAO.class.getName()).log(Level.SEVERE, null, ex);
        } finally{
            DBUtil.close(conn, ps, rs);
        }  
    }
}
