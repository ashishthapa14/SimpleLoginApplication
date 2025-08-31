package com.example.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class LoginDao {
    public static boolean login(String userName, String password) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/organization","root","root");
            PreparedStatement pStatement = connection.prepareStatement("select * from users where username=? and password=?");
            pStatement.setString(1, userName);
            pStatement.setString(2, password);
            ResultSet rSet = pStatement.executeQuery();
            if(rSet != null && rSet.next()) {
                return true;
            }
        } catch (Exception e) {
            // TODO: handle exception
            e.printStackTrace();
        }
        return false;
    }

}