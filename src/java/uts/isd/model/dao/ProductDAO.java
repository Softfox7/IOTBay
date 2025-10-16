package uts.isd.model.dao;

import java.sql.*;
import java.util.ArrayList;
import uts.isd.model.Payment;
import uts.isd.model.Product;

/* 
* DBManager is the primary DAO class to interact with the database. 
* Complete the existing methods of this classes to perform CRUD operations with the db.
*/

public class ProductDAO{

public static Product findProduct(int ID, String Type) throws SQLException {
   Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();    
   String fetch = "select * from ISDUSER.PRODUCTS where product_id = " + ID + " and product_type = '" + Type + "'";
   ResultSet rs = st.executeQuery(fetch);
      
   while(rs.next()){
    int product_ID = rs.getInt(1);
    String product_type = rs.getString(3);
        if (product_ID == ID && product_type.equals(Type)){
            String product_name = rs.getString(2);
            double product_price = rs.getInt(4);
            int product_quantity = rs.getInt(5);
           
         
            return new Product(product_ID, product_name, product_type, product_price, product_quantity);
        }
    }
   return null;
}

public static Product findProduct2(String Name, String Type) throws SQLException {
       Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
   String fetch = "select * from ISDUSER.PRODUCTS where product_name = '" + Name + "' and product_type = '" + Type + "'";
   ResultSet rs = st.executeQuery(fetch);
      
   while(rs.next()){
    String product_name = rs.getString(2);
    String product_type = rs.getString(3);
        if (product_name.equals(Name) && product_type.equals(Type)){
            int product_ID = rs.getInt(1);
            double product_price = rs.getInt(4);
            int product_quantity = rs.getInt(5);
           
         
            return new Product(product_ID, product_name, product_type, product_price, product_quantity);
        }
    }
   return null;
}

public static Product findProduct3(int id) throws SQLException {
       Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
   String fetch = "select * from ISDUSER.PRODUCTS where product_id = " + id + "";
   ResultSet rs = st.executeQuery(fetch);

   while(rs.next()){
    int product_ID = rs.getInt(1);
        if (product_ID == id){
            String product_name = rs.getString(2);
            String product_type = rs.getString(3);
            Double product_price = rs.getDouble(4);
            int product_quantity = rs.getInt(5);
           
            return new Product(product_ID, product_name, product_type, product_price, product_quantity);
        }
    }
   return null;
}

//Add a user-data into the database   
public static void addProduct(int product_ID, String product_name, String product_type, Double product_price,int product_quantity) throws SQLException {  
       Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
 st.executeUpdate("INSERT INTO ISDUSER.PRODUCTS " + "VALUES (" + product_ID + ",'" + product_name + "', '" + product_type + "', " + product_price + ","+product_quantity+")");   

}

//update a user details in the database   
public static void updateProduct(int product_ID, String product_name, String product_type, Double product_price,int product_quantity) throws SQLException {  
       Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
   st.executeUpdate("UPDATE ISDUSER.PRODUCTS SET product_name = '" + product_name + "', product_type = '" + product_type + "', product_price = " + product_price + ", product_quantity = " + product_quantity  + " WHERE product_ID = " + product_ID); 
}    

//delete a user from the database   
public static void deleteProduct(int product_ID) throws SQLException{      
       Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
   st.executeUpdate("DELETE from ISDUSER.PRODUCTS where product_ID = " + product_ID );
}

public static ArrayList<Product> fetchProduct() throws SQLException {
       Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
    String fetch = "Select * from PRODUCTS";
    ResultSet rs = st.executeQuery(fetch);
    ArrayList<Product> temp = new ArrayList<>();
    
    while(rs.next()) {
        int product_ID = rs.getInt(1);
        String product_name = rs.getString(2);
        String product_type = rs.getString(3);
        double product_price = rs.getDouble(4);
        int product_quantity = rs.getInt(5);
       
        temp.add(new Product(product_ID, product_name, product_type, product_price, product_quantity));
    }
    return temp;
}

public static boolean checkProduct(int product_ID) throws SQLException {
       Connection conn = DBUtil.getConnection();
   Statement st = conn.createStatement();
    String fetch = "select * from ISDUSER.ORDERS where product_ID = " + product_ID + "";
    ResultSet rs = st.executeQuery(fetch);
    
   while(rs.next()){
    int ID = rs.getInt(1);
        if (ID == product_ID){
            return true;
        }
    }
   return false;
}


}




