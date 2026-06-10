<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.Task" %>
<!DOCTYPE html>
<html>
<head>
    <title>STMS - Task List</title>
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
            <h1>My Tasks</h1>
            <a href="addTask.jsp" class="btn-add">+ Add New Task</a>
            
            <% 
            List<Task> tasks = (List<Task>) request.getAttribute("tasks");
            if (tasks != null && !tasks.isEmpty()) {
            %>
            <table>
                <thead>
                    <tr><th>ID</th><th>Title</th><th>Subject</th><th>Due Date</th><th>Status</th><th>Actions</th></tr>
                </thead>
                <tbody>
                <% for (Task task : tasks) { %>
                    <tr>
                        <td><%= task.getTaskId() %></td>
                        <td><%= task.getTitle() %></td>
                        <td><%= task.getSubject() %></td>
                        <td><%= task.getDueDate() %></td>
                        <td><%= task.getTaskStatus() %></td>
                        <td>
                            <a href="tasks?action=edit&id=<%= task.getTaskId() %>" class="btn-edit">Edit</a>
                            <a href="tasks?action=delete&id=<%= task.getTaskId() %>" class="btn-delete" onclick="return confirm('Delete this task?')">Delete</a>
                         </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
            <% } else { %>
                <p>No tasks yet. Click "Add New Task" to create one.</p>
            <% } %>
        </main>
    </div>
</body>
</html>