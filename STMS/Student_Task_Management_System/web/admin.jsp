<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.User" %>
<!DOCTYPE html>
<html>
<head>
    <title>STMS - Admin Panel</title>
    <link rel="stylesheet" href="style.css">
    <script src="validation.js"></script>
</head>
<body>
    <div class="dashboard-container">
        <nav class="sidebar">
            <h2>STMS Admin</h2>
            <ul>
                <li><a href="dashboard">Dashboard</a></li>
                <li><a href="tasks">Task List</a></li>
                <li><a href="notifications">Notifications</a></li>
                <li><a href="profile">Profile</a></li>
                <li><a href="admin">Admin Panel</a></li>
                <li><a href="logout">Logout</a></li>
            </ul>
        </nav>
        
        <main class="main-content">
            <h1>Administrator Panel - User Management</h1>
            
            <div class="create-user-form">
                <h2>Add New User</h2>
                <form action="admin" method="post" onsubmit="return validateAdminForm()">
                    <input type="hidden" name="action" value="create">
                    <div class="form-row">
                        <input type="text" name="fullName" placeholder="Full Name" required>
                        <input type="email" name="email" placeholder="Email" required>
                        <input type="password" name="password" placeholder="Password" required>
                    </div>
                    <div class="form-row">
                        <select name="role">
                            <option value="student">Student</option>
                            <option value="admin">Admin</option>
                        </select>
                        <select name="accountStatus">
                            <option value="active">Active</option>
                            <option value="inactive">Inactive</option>
                            <option value="pending">Pending</option>
                        </select>
                        <button type="submit">Add User</button>
                    </div>
                </form>
            </div>
            
            <h2>All System Users</h2>
            <p>Total Users: 
            <% 
            List<User> users = (List<User>) request.getAttribute("users");
            if (users != null) out.print(users.size());
            %>
            </p>
            
            <table>
                <thead>
                    <tr><th>User ID</th><th>Full Name</th><th>Email</th><th>Role</th><th>Status</th><th>Actions</th></tr>
                </thead>
                <tbody>
                <% if (users != null) {
                    int currentUserId = (int) session.getAttribute("userId");
                    for (User user : users) { 
                        if (user.getUserId() == currentUserId) continue;
                %>
                    <tr>
                        <td><%= user.getUserId() %></td>
                        <td><%= user.getFullName() %></td>
                        <td><%= user.getEmail() %></td>
                        <td><%= user.getRole() %></td>
                        <td><%= user.getAccountStatus() %></td>
                        <td>
                            <a href="admin?action=edit&id=<%= user.getUserId() %>" class="btn-edit">Edit</a>
                            <a href="admin?action=delete&id=<%= user.getUserId() %>" class="btn-delete" onclick="return confirm('Delete this user?')">Delete</a>
                        </td>
                    </tr>
                <% }
                } %>
                </tbody>
            </table>
            
            <% 
            User editUser = (User) request.getAttribute("editUser");
            if (editUser != null) { 
            %>
            <div class="edit-form">
                <h2>Edit User</h2>
                <form action="admin" method="post">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="userId" value="<%= editUser.getUserId() %>">
                    <div class="form-row">
                        <input type="text" name="fullName" value="<%= editUser.getFullName() %>" required>
                        <input type="email" name="email" value="<%= editUser.getEmail() %>" required>
                    </div>
                    <div class="form-row">
                        <select name="role">
                            <option value="student" <%= "student".equals(editUser.getRole()) ? "selected" : "" %>>Student</option>
                            <option value="admin" <%= "admin".equals(editUser.getRole()) ? "selected" : "" %>>Admin</option>
                        </select>
                        <select name="accountStatus">
                            <option value="active" <%= "active".equals(editUser.getAccountStatus()) ? "selected" : "" %>>Active</option>
                            <option value="inactive" <%= "inactive".equals(editUser.getAccountStatus()) ? "selected" : "" %>>Inactive</option>
                            <option value="pending" <%= "pending".equals(editUser.getAccountStatus()) ? "selected" : "" %>>Pending</option>
                        </select>
                        <button type="submit">Update User</button>
                        <a href="admin" class="btn-cancel">Cancel</a>
                    </div>
                </form>
            </div>
            <% } %>
        </main>
    </div>
</body>
</html>