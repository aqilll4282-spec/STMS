<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.Notification" %>
<!DOCTYPE html>
<html>
<head>
    <title>STMS - Notifications</title>
    <link rel="stylesheet" href="style.css">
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
            <h1>Notifications</h1>
            
            <% 
            List<Notification> notifications = (List<Notification>) request.getAttribute("notifications");
            if (notifications != null && !notifications.isEmpty()) {
            %>
            <table>
                <thead>
                    <tr><th>Message</th><th>Reminder Date</th><th>Status</th><th>Action</th></tr>
                </thead>
                <tbody>
                <% for (Notification notif : notifications) { %>
                    <tr class="<%= notif.isIsRead() ? "read" : "unread" %>">
                        <td><%= notif.getMessage() %></td>
                        <td><%= notif.getReminderDate() %></td>
                        <td><%= notif.isIsRead() ? "Read" : "Unread" %></td>
                        <td>
                            <% if (!notif.isIsRead()) { %>
                                <a href="notifications?action=read&id=<%= notif.getNotificationId() %>" class="btn-read">Mark Read</a>
                            <% } %>
                            <a href="notifications?action=delete&id=<%= notif.getNotificationId() %>" class="btn-delete" onclick="return confirm('Delete notification?')">Delete</a>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
            <% } else { %>
                <p>No notifications.</p>
            <% } %>
        </main>
    </div>
</body>
</html>