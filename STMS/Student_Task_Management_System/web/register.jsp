<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>STMS - Register</title>
    <link rel="stylesheet" href="style.css">
    <script src="validation.js"></script>
</head>
<body>
    <div class="container">
        <div class="form-container">
            <h1>Student Task Management System</h1>
            <h2>Register New Account</h2>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="error-msg"><%= request.getAttribute("error") %></div>
            <% } %>
            
            <form action="register" method="post" onsubmit="return validateRegisterForm()">
                <div class="form-group">
                    <label>Full Name:</label>
                    <input type="text" name="fullName" id="fullName" required>
                </div>
                <div class="form-group">
                    <label>Email:</label>
                    <input type="email" name="email" id="email" required>
                </div>
                <div class="form-group">
                    <label>Password:</label>
                    <input type="password" name="password" id="password" required>
                </div>
                <div class="form-group">
                    <label>Confirm Password:</label>
                    <input type="password" name="confirmPassword" id="confirmPassword" required>
                </div>
                <button type="submit">Register</button>
            </form>
            <p>Already have an account? <a href="login">Login here</a></p>
        </div>
    </div>
</body>
</html>