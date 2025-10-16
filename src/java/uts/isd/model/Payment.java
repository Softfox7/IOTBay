package uts.isd.model;

public class Payment
{
    private int paymentID;
    private String paymentMethod;
    private java.sql.Date paymentDate;
    private double paymentAmount;
    private long cardNumber;
    private int cvvNumber;
    private String expiryDate;
    private String paymentStatus;
    private int orderID;

    public Payment(int paymentID, String paymentMethod, java.sql.Date paymentDate, double paymentAmount, long cardNumber, int cvvNumber, String expiryDate, String paymentStatus, int orderID)
    {
        this.paymentID = paymentID;
        this.paymentMethod = paymentMethod;
        this.paymentDate = paymentDate;
        this.paymentAmount = paymentAmount;
        this.cardNumber = cardNumber;
        this.cvvNumber = cvvNumber;
        this.expiryDate = expiryDate;
        this.paymentStatus = paymentStatus;
        this.orderID = orderID;
    }

    public int getPaymentID()
    {
        return paymentID;
    }

    public void setPaymentID(int paymentID)
    {
        this.paymentID = paymentID;
    }

    public String getPaymentMethod()
    {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod)
    {
        this.paymentMethod = paymentMethod;
    }

    public java.sql.Date getPaymentDate()
    {
        return paymentDate;
    }

    public void setPaymentDate(java.sql.Date paymentDate)
    {
        this.paymentDate = paymentDate;
    }

    public double getPaymentAmount()
    {
        return paymentAmount;
    }

    public void setPaymentAmount(double paymentAmount)
    {
        this.paymentAmount = paymentAmount;
    }

    public long getCardNumber()
    {
        return cardNumber;
    }

    public void setCardNumber(long cardNumber)
    {
        this.cardNumber = cardNumber;
    }
    
    public long getCvvNumber()
    {
        return cvvNumber;
    }

    public void setCvvNumber(int cvvNumber)
    {
        this.cvvNumber = cvvNumber;
    }
    
    public String getExpiryDate()
    {
        return expiryDate;
    }

    public void setExpiryDate(String expiryDate)
    {
        this.expiryDate = expiryDate;
    }
    
    public String getPaymentStatus()
    {
        return paymentStatus;
    }

    public void setPaymentStatus(String expiryDate)
    {
        this.paymentStatus = paymentStatus;
    }

    public int getOrderID()
    {
        return orderID;
    }

    public void setOrderID(int orderID)
    {
        this.orderID = orderID;
    }

}

