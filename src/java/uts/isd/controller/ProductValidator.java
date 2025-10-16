package uts.isd.controller;

import java.io.Serializable;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.servlet.http.HttpSession;


   public class ProductValidator implements Serializable{ 
   private final String IDPattern = "[0-9]*";
   private final String namePattern = "([a-zA-Z]*)";
   private final String pricePattern = "[0-9]* ";
   private final String quantityPattern = "[0-9]*";

  public ProductValidator(){    }
   
   public boolean validate(String pattern, String input){
      Pattern regEx = Pattern.compile(pattern);       
      Matcher match = regEx.matcher(input);
      return match.matches(); 
   }
   
   public void clear(HttpSession session) {
       session.setAttribute("pidErr", "Enter product ID");
       session.setAttribute("nameErr", "Enter product name");
       session.setAttribute("typeErr", "Choose a type");
       session.setAttribute("priceErr", "Enter price");
       session.setAttribute("quaErr", "Enter quantity");
       session.setAttribute("existErr", "");
   }
   

   
   public boolean validateProductID(String product_ID) {
       return validate(IDPattern, product_ID);
   }
   
   public boolean validateProductName(String product_name) {
       return validate(namePattern, product_name);
   }
   
    public boolean validateProductType(String product_type) {
       return product_type.equals("Software") || product_type.equals("Computer") || product_type.equals("Other");
   }
   
   public boolean validateProductPrice(String product_price) {
       return validate(pricePattern, product_price);
   }
   
   public boolean validateProductQuantity(String product_quantity) {
       return validate(quantityPattern, product_quantity);
   }
   
   
}
