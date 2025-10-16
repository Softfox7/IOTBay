package uts.isd.model;

import java.io.Serializable;
import java.sql.*;
import java.util.LinkedList;
import java.util.List;

public class User implements Serializable 
{
    private int id;
    private String fName;
    private String lName;
    private String email;
    private String password;
    private String phone;
    private Date dob;
    private String gender;
    private String createdBy;
    private Timestamp createdDate;
    private String status;
    private List<Log> logs = new LinkedList<>();
    private boolean activate;

    public User(){};

    public User(int id, String fName, String lName, String email, String password, String phone, Date dob,
                String gender, String createdBy, Timestamp createdDate, String status,
                List<Log> logs,
                boolean activate)
    {
        this.id = id;
        this.fName = fName;
        this.lName = lName;
        this.email = email;
        this.password = password;
        this.phone = phone;
        this.dob = dob;
        this.gender = gender;
        this.createdBy = createdBy;
        this.createdDate = createdDate;
        this.status = status;
        this.logs = logs;
        this.activate = activate;
    }

    public int getId()
    {
        return id;
    }

    public void setId(int id)
    {
        this.id = id;
    }

    public String getfName()
    {
        return fName;
    }

    public void setfName(String fName)
    {
        this.fName = fName;
    }

    public String getlName()
    {
        return lName;
    }

    public void setlName(String lName)
    {
        this.lName = lName;
    }

    public String getEmail()
    {
        return email;
    }

    public void setEmail(String email)
    {
        this.email = email;
    }

    public String getPassword()
    {
        return password;
    }

    public void setPassword(String password)
    {
        this.password = password;
    }
    
    public void setPhone(String phone)
    {
        this.phone = phone;
    }
    
    public String getPhone()
    {
        return this.phone;
    }
    
    public Date getDob()
    {
        return dob;
    }

    public void setDob(Date dob)
    {
        this.dob = dob;
    }

    public String getGender()
    {
        return gender;
    }

    public void setGender(String gender)
    {
        this.gender = gender;
    }

    public String getCreatedBy()
    {
        return createdBy;
    }

    public void setCreatedBy(String createdBy)
    {
        this.createdBy = createdBy;
    }

    public Timestamp getCreatedDate()
    {
        return createdDate;
    }

    public void setCreatedDate(Timestamp createdDate)
    {
        this.createdDate = createdDate;
    }

    public String getStatus()
    {
        return status;
    }

    public void setStatus(String status)
    {
        this.status = status;
    }

    public boolean isActivate()
    {
        return activate;
    }

    public void setActivate(boolean activate)
    {
        this.activate = activate;
    }

    public List<Log> getLogs()
    {
        return logs;
    }

    public void setLogs(List<Log> logs)
    {
        this.logs = logs;
    }
}