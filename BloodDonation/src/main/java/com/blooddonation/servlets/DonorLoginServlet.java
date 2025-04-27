package com.blooddonation.servlets;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class DonorLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String donorId = request.getParameter("donorId");
        String contact = request.getParameter("contact");

        try (Connection conn = DBConnection.getConnection()) {
            String query = "SELECT * FROM donors WHERE donor_id = ? AND contact_number = ?";
            try (PreparedStatement ps = conn.prepareStatement(query)) {
                ps.setString(1, donorId);
                ps.setString(2, contact);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    // Donor found, forward to donor update page with existing details
                    request.setAttribute("donorId", rs.getString("donor_id"));
                    request.setAttribute("name", rs.getString("name"));
                    request.setAttribute("age", rs.getInt("age"));
                    request.setAttribute("bloodGroup", rs.getString("blood_group"));
                    request.setAttribute("contact", rs.getString("contact_number"));
                    request.getRequestDispatcher("updateDonor.jsp").forward(request, response);
                } else {
                    // Donor not found
                    response.sendRedirect("error.jsp");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
