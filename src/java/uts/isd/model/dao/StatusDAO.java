package uts.isd.model.dao;

import java.sql.*;
public class StatusDAO 
{
    private static Connection conn;
    private static PreparedStatement ps;
    private static ResultSet rs;;
    
    public static String getUserStatus(int userId) throws SQLException
    {
        conn = DBUtil.getConnection();
        String sql = "SELECT DESCRIPTION FROM STATUSTYPES S " + 
                     "INNER JOIN USERS U ON S.STATUS_TYPE = U.STATUS_TYPE " +
                     "WHERE USER_ID = ?";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, userId);
        rs = ps.executeQuery();
        return rs.next() ? rs.getString("DESCRIPTION") : null;
    }
}
