/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package uts.isd.model;

import java.io.IOException;
import java.sql.*;
import java.util.LinkedList;
import java.util.List;
import uts.isd.model.dao.CustomerDAO;
import uts.isd.model.dao.StaffDAO;
import uts.isd.model.dao.DBUtil;

/**
 *
 * @author 22387
 */
public class DBTEST {
    public static void main(String[] args) {

        List<User> customers = StaffDAO.getStaff("test", "test");
        for(User c: customers)
            System.out.println(c);
        String b[] = new String[2];
        b[2] = "SAd";
    }     
}
