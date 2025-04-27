<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Registration Successful</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f1f9f1;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .box {
            background-color: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.15);
            text-align: center;
        }
        h2 {
            color: #008060;
        }
        .id {
            font-size: 22px;
            margin-top: 20px;
            color: #004d33;
        }
        a {
            margin-top: 30px;
            display: inline-block;
            text-decoration: none;
            color: #006666;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="box">
        <h2>Thank You for Registering!</h2>
        <div class="id">
            Your Donor ID is: <strong>${donorId}</strong>
        </div>
        <p>Please save this ID. You can use it (along with your contact number) to log in again.</p>
        <a href="index.jsp">Back to Home</a>
    </div>
</body>
</html>
