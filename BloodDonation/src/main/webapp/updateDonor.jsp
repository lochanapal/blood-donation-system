<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.sql.*, com.blooddonation.servlets.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Update Donor Info - Blood Donation Portal</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f7f7f7; }
        .container { width: 50%; margin: auto; padding-top: 50px; }
        .card { background-color: white; padding: 30px; box-shadow: 0 0 10px rgba(0,0,0,0.1); border-radius: 8px; }
        h2 { color: #d6336c; }
        label { font-weight: bold; display: block; margin-bottom: 10px; }
        input[type="text"], input[type="number"], select {
            width: 100%; padding: 12px; border-radius: 8px; border: 1px solid #ccc; margin-bottom: 15px;
        }
        button[type="submit"] {
            background-color: #d6336c; color: white; padding: 12px 20px; border: none; border-radius: 8px; cursor: pointer;
        }
        button[type="submit"]:hover { background-color: #b02a50; }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <h2>Update Your Information</h2>
            <form action="UpdateDonorServlet" method="post">
                <input type="hidden" name="donorId" value="${donorId}" />

                <label for="name">Full Name:</label>
                <input type="text" id="name" name="name" value="${name}" required><br>

                <label for="age">Age:</label>
                <input type="number" id="age" name="age" value="${age}" required><br>

                <label for="bloodGroup">Blood Group:</label>
                <select id="bloodGroup" name="bloodGroup" required>
                    <option value="A+" ${bloodGroup == 'A+' ? 'selected' : ''}>A+</option>
                    <option value="A-" ${bloodGroup == 'A-' ? 'selected' : ''}>A-</option>
                    <option value="B+" ${bloodGroup == 'B+' ? 'selected' : ''}>B+</option>
                    <option value="B-" ${bloodGroup == 'B-' ? 'selected' : ''}>B-</option>
                    <option value="O+" ${bloodGroup == 'O+' ? 'selected' : ''}>O+</option>
                    <option value="O-" ${bloodGroup == 'O-' ? 'selected' : ''}>O-</option>
                    <option value="AB+" ${bloodGroup == 'AB+' ? 'selected' : ''}>AB+</option>
                    <option value="AB-" ${bloodGroup == 'AB-' ? 'selected' : ''}>AB-</option>
                </select><br>

                <label for="contact">Contact Number:</label>
                <input type="text" id="contact" name="contact" value="${contact}" required><br>

                <button type="submit">Update Information</button>
            </form>
        </div>
    </div>
</body>
</html>
