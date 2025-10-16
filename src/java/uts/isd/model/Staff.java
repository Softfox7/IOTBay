package uts.isd.model;

import java.io.Serializable;

public class Staff extends User implements Serializable
{
    private int staffId;
    private int permissionLevel;

    public Staff(int staffId, int permissionLevel)
    {
        this.staffId = staffId;
        this.permissionLevel = permissionLevel;
    }

    public Staff(){};

    public int getPermissionLevel()
    {
        return permissionLevel;
    }

    public void setPermissionLevel(int permissionLevel)
    {
        this.permissionLevel = permissionLevel;
    }

    public int getStaffId()
    {
        return staffId;
    }

    public void setStaffId(int staffId)
    {
        this.staffId = staffId;
    }
}
