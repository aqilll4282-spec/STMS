<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.Task" %>
<!DOCTYPE html>
<html>
<head>
    <title>STMS - Dashboard</title>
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
                <% if ("admin".equals(session.getAttribute("role"))) { %>
                    <li><a href="admin">Admin Panel</a></li>
                <% } %>
                <li><a href="logout">Logout</a></li>
            </ul>
        </nav>
        
        <main class="main-content">
            <h1>Welcome, <%= session.getAttribute("fullName") %>!</h1>
            
            <div class="stats">
                <div class="stat-card">
                    <h3>Pending Tasks</h3>
                    <p class="stat-number"><%= request.getAttribute("pendingCount") %></p>
                </div>
                <div class="stat-card">
                    <h3>Unread Notifications</h3>
                    <p class="stat-number"><%= request.getAttribute("unreadCount") %></p>
                </div>
            </div>
            
            <div class="upcoming-tasks">
                <h2>Upcoming Tasks (Next 3 Days)</h2>
                <a href="addTask.jsp" class="btn-add">+ Add New Task</a>
                
                <% 
                List<Task> upcomingTasks = (List<Task>) request.getAttribute("upcomingTasks");
                if (upcomingTasks != null && !upcomingTasks.isEmpty()) {
                %>
                <table>
                    <thead>
                        <tr><th>Title</th><th>Subject</th><th>Due Date</th><th>Status</th></tr>
                    </thead>
                    <tbody>
                    <% for (Task task : upcomingTasks) { %>
                        <tr>
                            <td><%= task.getTitle() %></td>
                            <td><%= task.getSubject() %></td>
                            <td><%= task.getDueDate() %></td>
                            <td><%= task.getTaskStatus() %></td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
                <% } else { %>
                    <p>No upcoming tasks. Great job!</p>
                <% } %>
            </div>
        </main>
    </div>
</body>
</html>