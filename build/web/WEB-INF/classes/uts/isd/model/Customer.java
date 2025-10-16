package uts.isd.model;

import java.io.Serializable;

public class Customer extends User implements Serializable
{
    private int customerId;

    public int getCustomerId()
    {
        return customerId;
    }

    public void setCustomerId(int customerId)
    {
        this.customerId = customerId;
    }
}