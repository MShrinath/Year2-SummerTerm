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


@WebServlet("/modeladd")
public class ModelServlet extends HttpServlet{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	
	protected void doPost(HttpServletRequest request, HttpServletResponse  response ) throws ServletException {
		
		String brand_id = request.getParameter("brand_id");
		String modelname = request.getParameter("modelname");
		
		
		try {
			String sql = "insert into model(name,brand_id)values(?,?)";
			Connection con  = DB.getCon();
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setString(1, modelname);
			pstmt.setString(2, brand_id);
		
			pstmt.executeUpdate();
			
			PrintWriter pw  = response.getWriter();
			pw.println("Model Added");
			
			
		}
		catch(Exception ex) {
			ex.printStackTrace();
		}
		
		
		
	}

}
