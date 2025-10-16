package uts.isd.model.dao;

import uts.isd.model.Payment;
import java.sql.*;
import java.util.ArrayList;
import uts.isd.model.Payment;

/* 
* DBManager is the primary DAO class to interact with the database. 
* Complete the existing methods of this classes to perform CRUD operations with the db.
*/

public class PaymentDAO{


//Find payment by id and date in the database   
public static Payment findPayment(int id, java.sql.Date date) throws SQLException {
   Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
   String fetch = "select * from ISDUSER.PAYMENTS where payment_id = " + id + " and payment_date = '" + date + "'";
   ResultSet rs = st.executeQuery(fetch);
      
   while(rs.next()){
    int paymentID = rs.getInt(1);
    java.sql.Date paymentDate = rs.getDate(3);
        if (paymentID == id && paymentDate.equals(date)){
            String paymentMethod = rs.getString(2);
            Double paymentAmount = rs.getDouble(4);
            long cardNumber = rs.getLong(5);
            int cvvNumber = rs.getInt(6);
            String expiryDate = rs.getString(7);
            String paymentStatus = rs.getString(8);
            int orderID = rs.getInt(9);
            return new Payment(paymentID, paymentMethod, paymentDate, paymentAmount, cardNumber, cvvNumber, expiryDate, paymentStatus, orderID);
        }
    }
   return null;
}

//Find user by email and password in the database   
public static Payment findPayment(int id) throws SQLException {
   Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
   String fetch = "select * from ISDUSER.PAYMENTS where payment_id = " + id + "";
   ResultSet rs = st.executeQuery(fetch);

   while(rs.next()){
    int paymentID = rs.getInt(1);
        if (paymentID == id){
            String paymentMethod = rs.getString(2);
            java.sql.Date paymentDate = rs.getDate(3);
            Double paymentAmount = rs.getDouble(4);
            long cardNumber = rs.getLong(5);
            int cvvNumber = rs.getInt(6);
            String expiryDate = rs.getString(7);
            String paymentStatus = rs.getString(8);
            int orderID = rs.getInt(9);
            return new Payment(paymentID, paymentMethod, paymentDate, paymentAmount, cardNumber, cvvNumber, expiryDate, paymentStatus, orderID);
        }
    }
   return null;
}

//Add a payment-data into the database   
public static void addPayment(int paymentID, String paymentMethod, java.sql.Date paymentDate, Double paymentAmount, long cardNumber, int cvvNumber, String expiryDate, String paymentStatus, int orderID) throws SQLException {      
   Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
    st.executeUpdate("INSERT INTO ISDUSER.PAYMENTS " + "VALUES (" + paymentID + ", '" + paymentMethod + "', '" + paymentDate + "', " + paymentAmount + ", " + cardNumber + ", " + cvvNumber + ", '" + expiryDate + "', '" + paymentStatus + "', "  + orderID + ")");  
}

//update a user details in the database   
public static void updatePayment(int paymentID, String paymentMethod, java.sql.Date paymentDate, Double paymentAmount, long cardNumber, int cvvNumber, String expiryDate, String paymentStatus, int orderID) throws SQLException {       
   Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
    st.executeUpdate("UPDATE ISDUSER.PAYMENTS SET payment_method = '" + paymentMethod + "', payment_date = '" + paymentDate + "', payment_amount = " + paymentAmount + ", card_number = " + cardNumber + ", cvv_number = " + cvvNumber + ", expiry_date = '" + expiryDate + "', payment_status = '" + paymentStatus + "', order_ID = " + orderID + " WHERE payment_ID = " + paymentID); 
}       

//delete a user from the database   
public static void deletePayment(int paymentID) throws SQLException{       
   Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
    st.executeUpdate("DELETE from ISDUSER.PAYMENTS where payment_ID = " + paymentID );
}

public static ArrayList<Payment> fetchWaitingPayments() throws SQLException {
   Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
    String fetch = "Select * from ISDUSER.PAYMENTS where payment_status='Waiting'";
    ResultSet rs = st.executeQuery(fetch);
    ArrayList<Payment> temp = new ArrayList<>();
    
    while(rs.next()) {
        int paymentID = rs.getInt(1);
        String paymentMethod = rs.getString(2);
        java.sql.Date paymentDate = rs.getDate(3);
        Double paymentAmount = rs.getDouble(4);
        long cardNumber = rs.getLong(5);
        int cvvNumber = rs.getInt(6);
        String expiryDate = rs.getString(7);
        String paymentStatus = rs.getString(8);
        int orderID = rs.getInt(9);
        temp.add(new Payment(paymentID, paymentMethod, paymentDate, paymentAmount, cardNumber, cvvNumber, expiryDate, paymentStatus, orderID));
    }
    return temp;
}
public static ArrayList<Payment> fetchFinishedPayments() throws SQLException {
   Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
    String fetch = "Select * from ISDUSER.PAYMENTS where payment_status='Finished'";
    ResultSet rs = st.executeQuery(fetch);
    ArrayList<Payment> temp = new ArrayList<>();
    
    while(rs.next()) {
        int paymentID = rs.getInt(1);
        String paymentMethod = rs.getString(2);
        java.sql.Date paymentDate = rs.getDate(3);
        Double paymentAmount = rs.getDouble(4);
        long cardNumber = rs.getLong(5);
        int cvvNumber = rs.getInt(6);
        String expiryDate = rs.getString(7);
        String paymentStatus = rs.getString(8);
        int orderID = rs.getInt(9);
        temp.add(new Payment(paymentID, paymentMethod, paymentDate, paymentAmount, cardNumber, cvvNumber, expiryDate, paymentStatus, orderID));
    }
    return temp;
}


public static boolean checkPayment(int ID, java.sql.Date date) throws SQLException {       
   Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
    String fetch = "select * from ISDUSER.PAYMENTS where payment_ID = " + ID + " and payment_Date = '" + date + "'";
   ResultSet rs = st.executeQuery(fetch);
      
   while(rs.next()){
    int paymentID = rs.getInt(1);
    java.sql.Date paymentDate = rs.getDate(3);
        if (paymentID == ID && paymentDate.equals(date)){
            return true;
        }
    }
   return false;
}

public static boolean checkPaymentOrder(int orderID) throws SQLException {
   Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
    String fetch = "select * from ISDUSER.ORDERS where order_ID = " + orderID + "";
    ResultSet rs = st.executeQuery(fetch);
    
   while(rs.next()){
    int ID = rs.getInt(1);
        if (ID == orderID){
            return true;
        }
    }
   return false;
}


public static void submitPayment(int paymentID) throws SQLException {
   Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
    st.executeUpdate("UPDATE ISDUSER.PAYMENTS SET payment_status = 'Finished' WHERE payment_ID = " + paymentID);
}

}