<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head><title>Existing Donor Login</title></head>
<body>
    <h2>Update Your Info</h2>
    <form action="LoadDonorDetailsServlet" method="post">
        <label>Donor ID:</label>
        <input type="text" name="donorId" required><br><br>

        <label>Contact Number:</label>
        <input type="text" name="contact" required><br><br>

        <button type="submit">Continue</button>
    </form>
</body>
</html>
