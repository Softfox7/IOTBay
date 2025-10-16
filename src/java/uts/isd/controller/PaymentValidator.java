package uts.isd.controller;

import java.io.Serializable;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.servlet.http.HttpSession;


   public class PaymentValidator implements Serializable{ 
   private final String IDPattern = "[0-9]*";
   private final String DatePattern = "/d {4}-/d {2}-/d {2}";
   private final String expiryDatePattern = "(0[1-9]|1[0-2])[/]([0-9]{2})";
   private final String cardNumberPattern = "[0-9]{16}";
   private final String cvvNumberPattern = "[0-9]{3}";

   public PaymentValidator(){    }
   
   public boolean validate(String pattern, String input){
      Pattern regEx = Pattern.compile(pattern);       
      Matcher match = regEx.matcher(input);
      return match.matches(); 
   }
   
   public boolean validatePaymentID(String paymentID) {
       return validate(IDPattern, paymentID);
   }
   
   public boolean validatePaymentMethod(String paymentMethod) {
       return paymentMethod.equals("debit card") || paymentMethod.equals("credit card");
   }
   
   public java.sql.Date StringToDate(String sDate) {  
        String str = sDate;
        SimpleDateFormat format = new SimpleDateFormat("yyyy-MM-dd");
        java.util.Date d = null;
        try {
            d = format.parse(str);
            }catch (ParseException e){
            }
        java.sql.Date date = new java.sql.Date(d.getTime());
        return date;
    }
   
   public boolean validatePaymentDate(String paymentDate){
       return validate(DatePattern, paymentDate);
   }
   
   public static boolean isAmount(String str){
       try{
            double d = Double.parseDouble(str);
            if(d>=0)
                return true;
       }catch(NumberFormatException ex){
           return false;
       }
       return false;
    }
   
   public boolean validatePaymentAmount(String paymentAmount) {
       return isAmount(paymentAmount);   
   }
   
   public boolean validateCardNumber(String cardNumber) {
       return validate(cardNumberPattern, cardNumber);
   }
   
   public boolean validateCvvNumber(String cvvNumber) {
       return validate(cvvNumberPattern, cvvNumber);
   }

   public boolean validateExpiryDate(String expiryDate){
      return validate(expiryDatePattern, expiryDate);   
   }
   
   public boolean validateOrderID(String orderID){
      return validate(IDPattern, orderID);   
   }
   
   public void clear(HttpSession session) {
       session.setAttribute("paymentIdErr", "Enter payment ID");
       session.setAttribute("paymentMethErr", "Choose one payment method from debit card/credit card");
       session.setAttribute("paymentAmountErr", "Enter total amount");
       session.setAttribute("paymentCardNoErr", "Enter card number (16 numbers)");
       session.setAttribute("paymentCvvErr", "Enter cvv number (last 3 digits)");
       session.setAttribute("paymentExpiryErr", "Enter card expiry date (mm/yy)");
       session.setAttribute("paymentOrdErr", "Enter existing order ID");
       session.setAttribute("paymentExistErr", "");
       session.setAttribute("paymentEditMethErr", "");
       session.setAttribute("paymentEditAmountErr", "");
       session.setAttribute("paymentEditCardNoErr", "");
       session.setAttribute("paymentEditCvvErr", "");
       session.setAttribute("paymentEditExpiryErr", "");
       session.setAttribute("paymentEditOrdErr", "");
       session.setAttribute("paymentUpdated", "");
   }
}