<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.sql.*, com.blooddonation.servlets.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
  <title>Donor List</title>
  <style>
    body { font-family: Arial, sans-serif; background: #f0f2f5; margin:0; padding:20px; }
    .card { background: white; max-width: 800px; margin: auto; border-radius:10px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.1); padding:30px; }
    h2 { color: #d6336c; text-align: center; margin-bottom: 20px; }
    table { width: 100%; border-collapse: collapse; }
    th, td { padding: 12px 8px; border: 1px solid #ddd; text-align: left; }
    th { background-color: #d6336c; color: white; }
    tr:nth-child(even) { background-color: #fafafa; }
  </style>
</head>
<body>
  <div class="card">
    <h2>Donor List for Hospital ID: <%= request.getAttribute("hospitalId") %></h2>
    <table>
      <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Age</th>
        <th>Blood Group</th>
        <th>Contact</th>
      </tr>
      <%
        int hid = (Integer) request.getAttribute("hospitalId");
        try ( Connection conn = DBConnection.getConnection();
              PreparedStatement ps = conn.prepareStatement(
                  "SELECT id,name,age,blood_group,contact_number FROM donors WHERE hospital_id = ?")
        ) {
          ps.setInt(1, hid);
          ResultSet rs = ps.executeQuery();
          while(rs.next()) {
      %>
      <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getInt("age") %></td>
        <td><%= rs.getString("blood_group") %></td>
        <td><%= rs.getString("contact_number") %></td>
      </tr>
      <%
          }
        } catch(Exception e) {
      %>
      <tr>
        <td colspan="5" style="color:red; text-align:center;">
          Error loading donors: <%= e.getMessage() %>
        </td>
      </tr>
      <%
        }
      %>
    </table>
  </div>
</body>
</html>
