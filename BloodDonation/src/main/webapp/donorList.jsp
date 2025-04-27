<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Donor List - Blood Donation Portal</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 0;
        }
        .header {
            background-color: #d6336c;
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 24px;
        }
        .container {a
            padding: 40px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        table, th, td {
            border: 1px solid #ccc;
        }
        th, td {
            padding: 12px;
            text-align: left;
        }
        th {
            background-color: #d6336c;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>

<div class="header">
    <h1>Donor List</h1>
</div>

<div class="container">
    <table>
        <thead>
            <tr>
                <th>Donor ID</th>
                <th>Name</th>
                <th>Age</th>
                <th>Blood Group</th>
                <th>Contact Number</th>
            </tr>
        </thead>
        <tbody>
            <%
                ResultSet donorList = (ResultSet) request.getAttribute("donorList");
                while (donorList.next()) {
                    int id = donorList.getInt("id");
                    String name = donorList.getString("name");
                    int age = donorList.getInt("age");
                    String bloodGroup = donorList.getString("blood_group");
                    String contact = donorList.getString("contact_number");
            %>
            <tr>
                <td><%= id %></td>
                <td><%= name %></td>
                <td><%= age %></td>
                <td><%= bloodGroup %></td>
                <td><%= contact %></td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>

</body>
</html>
