<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Task" %>
<!DOCTYPE html>
<html>
<head>
    <title>STMS - Add/Edit Task</title>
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
            <% 
            Task task = (Task) request.getAttribute("task");
            boolean isEdit = (task != null);
            String action = isEdit ? "update" : "create";
            String buttonText = isEdit ? "Update Task" : "Create Task";
            %>
            <h1><%= isEdit ? "Edit Task" : "Add New Task" %></h1>
            
            <form action="tasks" method="post" onsubmit="return validateTaskForm()">
                <input type="hidden" name="action" value="<%= action %>">
                <% if (isEdit) { %>
                    <input type="hidden" name="taskId" value="<%= task.getTaskId() %>">
                <% } %>
                
                <div class="form-group">
                    <label>Task Title:</label>
                    <input type="text" name="title" id="title" value="<%= isEdit ? task.getTitle() : "" %>" required>
                </div>
                <div class="form-group">
                    <label>Subject:</label>
                    <input type="text" name="subject" id="subject" value="<%= isEdit ? task.getSubject() : "" %>" required>
                </div>
                <div class="form-group">
                    <label>Due Date:</label>
                    <input type="date" name="dueDate" id="dueDate" value="<%= isEdit ? task.getDueDate() : "" %>" required>
                </div>
                <div class="form-group">
                    <label>Status:</label>
                    <select name="taskStatus">
                        <option value="pending" <%= isEdit && "pending".equals(task.getTaskStatus()) ? "selected" : "" %>>Pending</option>
                        <option value="in_progress" <%= isEdit && "in_progress".equals(task.getTaskStatus()) ? "selected" : "" %>>In Progress</option>
                        <option value="completed" <%= isEdit && "completed".equals(task.getTaskStatus()) ? "selected" : "" %>>Completed</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Description:</label>
                    <textarea name="description" rows="4"><%= isEdit ? task.getDescription() : "" %></textarea>
                </div>
                <button type="submit"><%= buttonText %></button>
                <a href="tasks" class="btn-cancel">Cancel</a>
            </form>
        </main>
    </div>
</body>
</html>