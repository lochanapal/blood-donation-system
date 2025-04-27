package com.blooddonation.servlets;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.sql.*;

@WebServlet("/ExistingDonorServlet")
public class ExistingDonorServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String donorId = request.getParameter("donorId");
        String contact = request.getParameter("contact");

        try (Connection conn = DBConnection.getConnection()) {
            String query = "SELECT * FROM donors WHERE id = ? AND contact_number = ?";
            try (PreparedStatement ps = conn.prepareStatement(query)) {
                ps.setInt(1, Integer.parseInt(donorId));
                ps.setString(2, contact);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    // Forward to updateDonor.jsp with attributes
                    request.setAttribute("donorId", rs.getInt("id"));
                    request.setAttribute("name", rs.getString("name"));
                    request.setAttribute("age", rs.getInt("age"));
                    request.setAttribute("bloodGroup", rs.getString("blood_group"));
                    request.setAttribute("contact", rs.getString("contact_number"));
                    request.getRequestDispatcher("updateDonor.jsp").forward(request, response);
                } else {
                    response.sendRedirect("notFound.jsp");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
