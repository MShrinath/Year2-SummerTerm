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


@WebServlet("/caradd")
public class CarServlet extends HttpServlet{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	
	protected void doPost(HttpServletRequest request, HttpServletResponse  response ) throws ServletException {
		
		String title = request.getParameter("title");
		String description = request.getParameter("description");
		String year = request.getParameter("year");
		String price = request.getParameter("price");
		String model_id = request.getParameter("model_id");
		String member_id = request.getParameter("member_id");

		
		
		try {
			String sql = "insert into car(title,description,year,price,model_id,member_id)values(?,?,?,?,?,?)";
			Connection con  = DB.getCon();
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setString(1, title);
			pstmt.setString(2, description);
			pstmt.setString(3, year);
			pstmt.setString(4, price);
			pstmt.setString(5, model_id);
			pstmt.setString(6, member_id);
		
			pstmt.executeUpdate();
			
			PrintWriter pw  = response.getWriter();
			pw.println("Car Added");
			
			
		}
		catch(Exception ex) {
			ex.printStackTrace();
		}
		
		
		
	}

}
