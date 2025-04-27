<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.sql.*, com.blooddonation.servlets.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Blood Donation Portal</title>
    <style>
        /* Styles for the page */
    </style>
</head>
<body>
    <h2>Existing Donor Login</h2>
    <form action="DonorLoginServlet" method="post">
        <label for="donorId">Donor ID:</label>
        <input type="text" id="donorId" name="donorId" required><br><br>
        
        <label for="contact">Contact Number:</label>
        <input type="text" id="contact" name="contact" required><br><br>

        <button type="submit">Login</button>
    </form>
</body>
</html>
