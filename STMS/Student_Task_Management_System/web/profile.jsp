<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.User" %>
<!DOCTYPE html>
<html>
<head>
    <title>STMS - Profile</title>
    <link rel="stylesheet" href="style.css">
    <script src="validation.js"></script>
</head>
<body>
    <div class="dashboard-container">
        <nav class="sidebar">
            <h2>STMS</h2>
            <ul>
                <li><a href="dashboard">Dashboard</a></li>
                <li><a href="tasks">Task List</a></li>
                <li><a href="notifications">Notifications</a></li>
                <li><a href="profile">Profile</a></li>
                <li><a href="logout">Logout</a></li>
            </ul>
        </nav>
        
        <main class="main-content">
            <h1>My Profile</h1>
            
            <% if (request.getAttribute("success") != null) { %>
                <div class="success-msg"><%= request.getAttribute("success") %></div>
            <% } %>
            
            <% 
            User user = (User) request.getAttribute("user");
            if (user != null) {
            %>
            <form action="profile" method="post" onsubmit="return validateProfileForm()">
                <div class="form-group">
                    <label>Full Name:</label>
                    <input type="text" name="fullName" id="fullName" value="<%= user.getFullName() %>" required>
                </div>
                <div class="form-group">
                    <label>Email:</label>
                    <input type="email" name="email" id="email" value="<%= user.getEmail() %>" required>
                </div>
                <div class="form-group">
                    <label>New Password:</label>
                    <input type="password" name="password" placeholder="Leave blank to keep current">
                </div>
                <button type="submit">Update Profile</button>
            </form>
            <% } %>
        </main>
    </div>
</body>
</html>