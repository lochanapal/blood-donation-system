package com.blooddonation.servlets;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class LoadDonorDetailsServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String donorId = request.getParameter("donorId");
        String contact = request.getParameter("contact");

        try (Connection conn = DBConnection.getConnection()) {
            String query = "SELECT * FROM donors WHERE id = ? AND contact_number = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, Integer.parseInt(donorId));
            ps.setString(2, contact);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                request.setAttribute("donorId", rs.getInt("id"));
                request.setAttribute("name", rs.getString("name"));
                request.setAttribute("age", rs.getInt("age"));
                request.setAttribute("bloodGroup", rs.getString("blood_group"));
                request.setAttribute("contact", rs.getString("contact_number"));

                RequestDispatcher dispatcher = request.getRequestDispatcher("updateDonor.jsp");
                dispatcher.forward(request, response);
            } else {
                response.sendRedirect("notFound.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
