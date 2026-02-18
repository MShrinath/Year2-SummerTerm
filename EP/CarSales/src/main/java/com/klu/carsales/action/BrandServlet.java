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


@WebServlet("/brandadd")
public class BrandServlet extends HttpServlet{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	
	protected void doPost(HttpServletRequest request, HttpServletResponse  response ) throws ServletException {
		
		String brandname = request.getParameter("brandname");
		
		
		try {
			String sql = "insert into brand(name)values(?)";
			Connection con  = DB.getCon();
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setString(1, brandname);
		
			pstmt.executeUpdate();
			
			PrintWriter pw  = response.getWriter();
			pw.println("Brand Added");
			
			
		}
		catch(Exception ex) {
			ex.printStackTrace();
		}
		
		
		
	}

}
