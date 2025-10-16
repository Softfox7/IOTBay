package uts.isd.model;

import java.io.Serializable;
import java.sql.Timestamp;

public class Log implements Serializable
{
    private int logId;
    private Timestamp createdTime;
    private String description;

    public Log(){};

    public Log(int logId, Timestamp createdTime, String description)
    {
        this.logId = logId;
        this.createdTime = createdTime;
        this.description = description;
    }

    public int getLogId()
    {
        return logId;
    }

    public void setLogId(int logId)
    {
        this.logId = logId;
    }

    public Timestamp getCreatedTime()
    {
        return createdTime;
    }

    public void setCreatedTime(Timestamp createdTime)
    {
        this.createdTime = createdTime;
    }

    public String getDescription()
    {
        return description;
    }

    public void setDescription(String description)
    {
        this.description = description;
    }
}
