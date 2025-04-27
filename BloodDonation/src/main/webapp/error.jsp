<!DOCTYPE html>
<html>
<head>
    <title>Registration Error</title>
</head>
<body>
    <h2>Something went wrong. Please try again later.</h2>
    <a href="index.jsp">Go back to home page</a>
    <%= request.getAttribute("error") != null ? request.getAttribute("error") : "Something went wrong." %>
    
</body>
</html>
