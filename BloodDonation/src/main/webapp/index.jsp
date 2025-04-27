<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.sql.*, com.blooddonation.servlets.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Blood Donation Portal</title>
    <style>
        /* General body styles */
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
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .container {
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px;
        }

        .card {
            background-color: white;
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
            padding: 30px;
            border-radius: 10px;
            width: 100%;
            max-width: 600px;
        }

        .card h2 {
            text-align: center;
            color: #d6336c;
            font-size: 28px;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            font-weight: bold;
            margin-bottom: 8px;
            display: block;
            color: #333;
        }

        input[type="text"], input[type="number"], select {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
            box-sizing: border-box;
            font-size: 16px;
        }

        select {
            padding-right: 20px;
        }

        button[type="submit"] {
            background-color: #d6336c;
            color: white;
            padding: 12px;
            border: none;
            width: 100%;
            font-size: 18px;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        button[type="submit"]:hover {
            background-color: #b02a50;
        }

        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background: white;
            padding: 30px;
            width: 400px;
            border-radius: 10px;
        }

        .close {
            font-size: 24px;
            color: #aaa;
            cursor: pointer;
            float: right;
        }

        .close:hover {
            color: #d6336c;
        }

        /* Toggle button styling */
        .toggle-buttons {
            display: flex;
            justify-content: center;
            margin-bottom: 25px;
            gap: 20px;
        }

        .toggle-btn input {
            display: none;
        }

        .toggle-btn {
            border: 2px solid #ccc;
            border-radius: 30px;
            padding: 10px 20px;
            cursor: pointer;
            transition: all 0.3s;
            font-weight: bold;
            color: #333;
        }

        .toggle-btn input:checked + span {
            background-color: #d6336c;
            color: white;
            border-color: #d6336c;
            padding: 10px 20px;
            border-radius: 30px;
        }

        .toggle-btn span:hover {
            background-color: #f8d7da;
        }

        @media (max-width: 600px) {
            .card {
                width: 90%;
            }
        }
    </style>
</head>
<body>

<div class="header">
    <h1>Welcome to the Blood Donation Portal</h1>
</div>

<div class="container">
    <div class="card">

        <!-- Toggle Buttons for New vs Existing Donor -->
        <div class="toggle-buttons">
            <label class="toggle-btn">
                <input type="radio" name="user_type" value="new" checked>
                <span>Register as Donor</span>
            </label>
            <label class="toggle-btn">
                <input type="radio" name="user_type" value="existing">
                <span>Existing Donor</span>
            </label>
        </div>

        <!-- New Donor Form -->
        <form id="newDonorForm" action="DonorRegisterServlet" method="post">
            <h2>Register as Donor</h2>

            <div class="form-group">
                <label for="name">Full Name</label>
                <input type="text" id="name" name="name" required>
            </div>

            <div class="form-group">
                <label for="age">Age</label>
                <input type="number" id="age" name="age" required>
            </div>

            <div class="form-group">
                <label for="bloodGroup">Blood Group</label>
                <select id="bloodGroup" name="bloodGroup" required>
                    <option value="A+">A+</option>
                    <option value="A-">A-</option>
                    <option value="B+">B+</option>
                    <option value="B-">B-</option>
                    <option value="O+">O+</option>
                    <option value="O-">O-</option>
                    <option value="AB+">AB+</option>
                    <option value="AB-">AB-</option>
                </select>
            </div>

            <div class="form-group">
                <label for="contact">Contact Number</label>
                <input type="text" id="contact" name="contact" required>
            </div>

            <div class="form-group">
                <label for="hospital">Select Hospital</label>
                <select id="hospital" name="hospital_id" required>
                    <%
                        try ( Connection conn = DBConnection.getConnection();
                              Statement stmt = conn.createStatement();
                              ResultSet rs = stmt.executeQuery("SELECT id, name FROM hospitals") ) {
                            while(rs.next()) {
                                out.print("<option value='" + rs.getInt("id") + "'>" + rs.getString("name") + "</option>");
                            }
                        } catch (Exception e) {
                            out.println("<option disabled>Error loading hospitals</option>");
                        }
                    %>
                </select>
            </div>

            <button type="submit">Register Donor</button>
        </form>

<div id="existingDonorForm" style="display: none;">
  <h2>Welcome Back!</h2>
  <form action="ExistingDonorServlet" method="post">
      <div class="form-group">
        <label for="donorId">Donor ID:</label>
        <input type="number" id="donorId" name="donorId" required>
      </div>
      <div class="form-group">
        <label for="contactExisting">Contact Number:</label>
        <input type="text" id="contactExisting" name="contact" required>
      </div>
      <button type="submit">Login</button>
  </form>
</div>

<div style="max-width: 500px; margin: auto; padding: 20px;">
    <h2 style="font-weight: bold; margin-bottom: 20px;">Hospital Login</h2>
    
    <form action="HospitalLoginServlet" method="post">
        <!-- Hospital ID -->
        <div style="margin-bottom: 15px;">
            <label for="hospitalId" style="font-weight: bold;">Hospital ID</label>
            <input type="text" name="hospitalId" id="hospitalId" class="form-control" 
                   placeholder="Enter Hospital ID" required 
                   style="width: 100%; padding: 10px; border-radius: 6px; border: 1px solid #ccc;">
        </div>

        <!-- Password -->
        <div style="margin-bottom: 20px;">
            <label for="password" style="font-weight: bold;">Password</label>
            <input type="password" name="password" id="password" class="form-control" 
                   placeholder="Enter Password" required 
                   style="width: 100%; padding: 10px; border-radius: 6px; border: 1px solid #ccc;">
        </div>

        <!-- Login Button -->
        <button type="submit" 
                style="width: 100%; background-color: #d6336c; color: white; 
                       padding: 12px; border: none; border-radius: 6px; font-size: 18px;">
            Login
        </button>
    </form>

    <%-- Optional: Display error message if login fails --%>
    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
        <p style="color: red; margin-top: 15px;"><%= error %></p>
    <%
        }
    %>
</div>

<!-- Toggle Script -->
<script>
  function toggleHospitalLogin() {
    var form = document.getElementById("hospitalLoginForm");
    form.style.display = form.style.display === "none" ? "block" : "none";
  }
</script>


<script>
    // Modal controls
    function openModal() {
        document.getElementById("hospitalModal").style.display = "flex";
    }

    function closeModal() {
        document.getElementById("hospitalModal").style.display = "none";
    }

    window.onclick = function(event) {
        let modal = document.getElementById("hospitalModal");
        if (event.target == modal) {
            modal.style.display = "none";
        }
    }

    // Toggle form view
    document.querySelectorAll('input[name="user_type"]').forEach((radio) => {
        radio.addEventListener('change', function () {
            const isNew = this.value === "new";
            document.getElementById("newDonorForm").style.display = isNew ? "block" : "none";
            document.getElementById("existingDonorForm").style.display = isNew ? "none" : "block";
        });
    });
</script>

</body>
</html>
