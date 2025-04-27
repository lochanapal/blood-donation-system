package com.blooddonation.servlets;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class DonorRegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get form parameters
        String name = request.getParameter("name");
        int age = Integer.parseInt(request.getParameter("age"));
        String bloodGroup = request.getParameter("bloodGroup");
        String contact = request.getParameter("contact");
        int hospitalId = Integer.parseInt(request.getParameter("hospital_id"));

        // Database connection and insertion logic
        try (Connection conn = DBConnection.getConnection()) {
            String query = "INSERT INTO donors (name, age, blood_group, contact_number, hospital_id) VALUES (?, ?, ?, ?, ?)";
            
            // Get generated keys (Donor ID)
            try (PreparedStatement ps = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
                ps.setString(1, name);
                ps.setInt(2, age);
                ps.setString(3, bloodGroup);
                ps.setString(4, contact);
                ps.setInt(5, hospitalId);
                
                int result = ps.executeUpdate();

                if (result > 0) {
                    ResultSet generatedKeys = ps.getGeneratedKeys();
                    if (generatedKeys.next()) {
                        int donorId = generatedKeys.getInt(1);
                        request.setAttribute("donorId", donorId);
                        request.getRequestDispatcher("success.jsp").forward(request, response);
                    }
                } else {
                    response.sendRedirect("error.jsp");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");  // Redirect to an error page in case of exception
        }
    }
}
