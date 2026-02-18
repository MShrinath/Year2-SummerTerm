package com.klu.carsales.action;

import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.klu.carsales.db.DB;


@WebServlet("/reg")
public class RegServlet extends HttpServlet{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	
	protected void doPost(HttpServletRequest request, HttpServletResponse  response ) throws ServletException {
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String photo = request.getParameter("photo");
		String mobile = request.getParameter("mobile");
		
		
		try {
			String sql = "insert into member(name,email,password,photo,mobile)values(?,?,?,?,?)";
			Connection con  = DB.getCon();
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setString(1, name);
			pstmt.setString(2, email);
			pstmt.setString(3, password);
			pstmt.setString(4, photo);
			pstmt.setString(5, mobile);
			pstmt.executeUpdate();
			
			PrintWriter pw  = response.getWriter();
			pw.println("Registration Success");
			
			
		}
		catch(Exception ex) {
			ex.printStackTrace();
		}
		
		
		
	}

}
