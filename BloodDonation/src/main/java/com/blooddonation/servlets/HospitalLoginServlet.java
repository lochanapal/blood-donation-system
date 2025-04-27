package com.blooddonation.servlets;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/HospitalLoginServlet")
public class HospitalLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set response content type
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Get hospital ID and password from form
        String hospitalIdStr = request.getParameter("hospitalId");
        String password = request.getParameter("password");

        try {
            int hospitalId = Integer.parseInt(hospitalIdStr);

            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to database
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/blood_donation", "root", "BGSnps@10G#442");

            // Prepare SQL statement
            String sql = "SELECT * FROM hospitals WHERE id = ? AND password = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, hospitalId);
            stmt.setString(2, password);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                // Valid credentials — forward to hospitalDashboard.jsp
                request.setAttribute("hospitalId", hospitalId);
                RequestDispatcher dispatcher = request.getRequestDispatcher("hospitalDashboard.jsp");
                dispatcher.forward(request, response);
            } else {
                out.println("<h3>Invalid Hospital ID or Password</h3>");
                out.println("<a href='index.jsp'>Back to Login</a>");
            }

            conn.close();

        } catch (NumberFormatException e) {
            out.println("<h3>Hospital ID must be a number.</h3>");
            out.println("<a href='index.jsp'>Back to Login</a>");
        } catch (Exception e) {
            e.printStackTrace(out);
            out.println("<h3>Error occurred: " + e.getMessage() + "</h3>");
        }
    }
}
