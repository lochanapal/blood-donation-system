package com.blooddonation.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

//@WebServlet("/UpdateDonorServlet")
public class UpdateDonorServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data
        String donorIdStr = request.getParameter("donorId");
        String name = request.getParameter("name");
        String ageStr = request.getParameter("age");
        String bloodGroup = request.getParameter("bloodGroup");
        String contact = request.getParameter("contact");

        // Log the received values to check if the form data is being captured correctly
        System.out.println("Received data: ID=" + donorIdStr + ", Name=" + name + ", Age=" + ageStr + 
                           ", Blood Group=" + bloodGroup + ", Contact=" + contact);

        // Validate inputs
        if (donorIdStr == null || name == null || ageStr == null || bloodGroup == null || contact == null) {
            response.sendRedirect("error.jsp");  // Redirect to error page if any data is missing
            return;
        }

        try {
            // Convert age and donorId to integers
            int donorId = Integer.parseInt(donorIdStr);
            int age = Integer.parseInt(ageStr);

            // Establish a database connection
            try (Connection conn = DBConnection.getConnection()) {
                // SQL query to update the donor information
                String updateSQL = "UPDATE donors SET name = ?, age = ?, blood_group = ?, contact_number = ? WHERE id = ?";

                try (PreparedStatement ps = conn.prepareStatement(updateSQL)) {
                    // Set parameters for the PreparedStatement
                    ps.setString(1, name);
                    ps.setInt(2, age);
                    ps.setString(3, bloodGroup);
                    ps.setString(4, contact);
                    ps.setInt(5, donorId);

                    // Execute the update query
                    int cnt = ps.executeUpdate();
                    System.out.println("Rows updated: " + cnt);  // Log the result

                    // Check if update was successful
                    if (cnt > 0) {
                        response.sendRedirect("updateSuccess.jsp");  // Redirect to success page
                    } else {
                        response.sendRedirect("error.jsp");  // Redirect to error page if no rows were updated
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();  // Log any SQL exceptions
            response.sendRedirect("error.jsp");  // Redirect to error page on SQL failure
        } catch (NumberFormatException e) {
            e.printStackTrace();  // Log any number format issues
            response.sendRedirect("error.jsp");  // Redirect to error page on number format issues
        }
    }
}
