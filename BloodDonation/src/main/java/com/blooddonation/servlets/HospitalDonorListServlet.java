package com.blooddonation.servlets;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class HospitalDonorListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int hospitalId = Integer.parseInt(request.getParameter("hospitalId"));  // This is the ID of the logged-in hospital

        try (Connection conn = DBConnection.getConnection()) {
            String query = "SELECT id, name, age, blood_group, contact_number FROM donors WHERE hospital_id = ?";
            try (PreparedStatement ps = conn.prepareStatement(query)) {
                ps.setInt(1, hospitalId);
                ResultSet rs = ps.executeQuery();

                request.setAttribute("donorList", rs);
                RequestDispatcher dispatcher = request.getRequestDispatcher("donorList.jsp");
                dispatcher.forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
