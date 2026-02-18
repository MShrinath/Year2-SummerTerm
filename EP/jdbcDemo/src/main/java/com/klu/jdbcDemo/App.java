package com.klu.jdbcDemo;

import java.io.*;
import java.sql.*;
import java.util.Properties;

import java.sql.DriverManager;
 
public class App 
{
    public static void main( String[] args )throws Exception
    {
    	Properties props = new Properties();
    	props.load(new FileInputStream("resources/jdbc.properties"));
        String url = props.getProperty("url");
        String uname = props.getProperty("uname");
        String pwd = props.getProperty("pwd");
        Class.forName(props.getProperty("driver_class"));
        Connection con = DriverManager.getConnection(url, uname, pwd);
        if (con != null)
        	System.out.println("connected...");
        else
        	System.out.println("not connected...");

//        //table creation in the db from java application
//        String vsql = "create table student(sid INT(10) primary key,sname VARCHAR(40),course VARCHAR(40))";
//        String vsql1 = "insert into student values(1001,'Raja','EP')";
//        String vsql2 = "insert into student values(1002,'Rajini','PFSD')";
//        ih
////        //creating Statement object
//        Statement stmt = con.createStatement();
//        
//        
//        stmt.executeUpdate(vsql);
//        int a = stmt.executeUpdate(vsql1);
//        int b = stmt.executeUpdate(vsql2);
//        System.out.println(a+" "+b);
        
//        String vsql3 = "update student set course='JFSD' where sid = 1001";
//        stmt.executeUpdate(vsql3);
//        System.out.println("Updated");
//        String vsql4 = "delete from student where sid = 1002";
//        stmt.executeUpdate(vsql4);
//        System.out.println("Deleted");
//        String vsql5 = "insert into student values(1002,'Charan','ENG')";
//        String vsql6 = "insert into student values(1003,'Tarak','MP')";
//        String vsql7 = "insert into student values(1004,'Sohan','PSQT')";
//        
//        stmt.executeUpdate(vsql5);
//        stmt.executeUpdate(vsql6);
//        stmt.executeUpdate(vsql7);
        
//        PreparedStatement pstmt = con.prepareStatement("insert into student values(?,?,?)");
//        pstmt.setInt(1, 1005);
//        pstmt.setString(2, "Gyanadeep");
//        pstmt.setString(3, "MFC");
//        pstmt.execute();
//        System.out.println("PStatement used");


//        Statement stmt = con.createStatement();
//        String qsql = "select * from student";
//        ResultSet rs = stmt.executeQuery(qsql);
//        System.out.println("Current row:"+rs.getRow());
//        
//        while(rs.next()) {
//        	System.out.println("Student ID: "+rs.getInt(1));
//        	System.out.println("Student Name: "+rs.getString(2));
//        	System.out.println("Student Course: "+rs.getString(3));
//        	System.out.println("------------------");
//        }
        

//        Statement stmt = con.createStatement();
//        String qsql = "select * from student where sid = 1005";
//        ResultSet rs = stmt.executeQuery(qsql);
//        
//        while(rs.next()) {
//        	System.out.println("Student ID: "+rs.getInt(1));
//        	System.out.println("Student Name: "+rs.getString(2));
//        	System.out.println("Student Course: "+rs.getString(3));
//        	System.out.println("------------------");
//        }
        
//        String vsql1 = "select * from student";
//        
//        Statement stmt = con.createStatement(ResultSet.TYPE_SCROLL_INSENSITIVE,ResultSet.CONCUR_UPDATABLE);
//        //Statement stmt = con.createStatement();
//        
//        ResultSet rs = stmt.executeQuery(vsql1);
//        
//        //to know the current row position of rs
//        System.out.println("Current Row:" + rs.getRow());
//        
//        //to move to last row() in the rs
//        System.out.println("Last row details:");
//        if(rs.last()) {
//          System.out.println("Student ID: " + rs.getInt(1));
//          System.out.println("Student Name: " + rs.getString(2));
//          System.out.println("Student Course:" + rs.getString(3));
//          System.out.println("-------------------");
//        }else
//          System.out.println("Record not found");
//        
//        //to know current row position
//        System.out.println("Current Row:" + rs.getRow());
//        
//        //to move to second row in rs
//        if(rs.absolute(2)) {
//          System.out.println("Student ID: " + rs.getInt(1));
//          System.out.println("Student Name: " + rs.getString(2));
//          System.out.println("Student Course:" + rs.getString(3));
//          System.out.println("-------------------");
//        }else
//          System.out.println("Record not found");
//        
//        //to know current row position
//        System.out.println("Current Row:" + rs.getRow());
//        
//        //to move to before first row in rs
//        rs.beforeFirst();
//        //to know current row position
//        System.out.println("Current Row:" + rs.getRow());
//        
//        //to move to 3rd row to update the column in rs then in db also
//        rs.absolute(3);
//        //update the column data in the rs first
//        rs.updateString("sname", "Rajanikanth");
//        //to update same in the db also
//        rs.updateRow();
//        
//        System.out.println("Student detauls after updation:");
//        System.out.println("Student ID: " + rs.getInt(1));
//        System.out.println("Student Name: " + rs.getString(2));
//        System.out.println("Student Course:" + rs.getString(3));
//        System.out.println("-------------------");
        
//        CallableStatement cstmt = con.prepareCall("{call sample_proc()}");
//        //execute the procedure
//        ResultSet rs = cstmt.executeQuery();
//        while(rs.next()) {
//          System.out.println("SID:" + rs.getInt(1));
//          System.out.println("SNAME:" + rs.getString(2));
//          System.out.println("COURSE:" + rs.getString(3));
//        }
        
        
//        CallableStatement cstmt = con.prepareCall("{call getStudentDetails(?)}");
//        //pass value into positional in parameter
//        cstmt.setInt(1, 1002);
//        //execute the procedure
//        ResultSet rs = cstmt.executeQuery();
//        if(rs.next()) {
//          System.out.println("SID:" + rs.getInt(1));
//          System.out.println("SNAME:" + rs.getString(2));
//          System.out.println("COURSE:" + rs.getString(3));
//        }else
//          System.out.println("Record Not Found");
        
        
        CallableStatement cstmt = con.prepareCall("{call getNoofStudents(?)}");
        //register out parameter using Types class into positional parameter
        cstmt.registerOutParameter(1, Types.INTEGER);
        //execute the procedure
        cstmt.execute();
        System.out.println("No.of Students:" + cstmt.getInt(1));
   }

}
