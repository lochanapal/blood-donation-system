<!DOCTYPE html>
<html>
<head>
  <title>Hospital Login</title>
  <style>
    body{font-family:Arial,sans-serif; background:#f8f9fa; display:flex;
         justify-content:center;align-items:center;height:100vh;margin:0;}
    .login-card{background:#fff;padding:2rem;border-radius:8px;
                box-shadow:0 4px 8px rgba(0,0,0,0.1);width:300px;}
    label, input{display:block;width:100%;margin-bottom:1rem;}
    input[type=text],input[type=password]{padding:0.5rem;
        border:1px solid #ccc;border-radius:4px;}
    button{width:100%;padding:0.75rem;background:#d6336c;color:#fff;
           border:none;border-radius:4px;cursor:pointer;}
    button:hover{background:#b02a50;}
  </style>
</head>
<body>
  <div class="login-card">
    <h2>Hospital Login</h2>
    <form action="HospitalLoginServlet" method="post">
      <label for="hid">Hospital ID</label>
      <input type="text" id="hid" name="hospital_id" required>
      <label for="pwd">Password</label>
      <input type="password" id="pwd" name="password" required>
      <button type="submit">Log In</button>
    </form>
    <c:if test="${not empty error}">
      <p style="color:red;">${error}</p>
    </c:if>
  </div>
</body>
</html>
