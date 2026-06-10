/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dao.TaskDAO;
import dao.NotificationDAO;
import model.Task;
import model.Notification;
import java.io.IOException;
import java.sql.Date;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/tasks")
public class TaskServlet extends HttpServlet {
    
    private TaskDAO taskDAO = new TaskDAO();
    private NotificationDAO notificationDAO = new NotificationDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login");
            return;
        }
        
        int userId = (int) session.getAttribute("userId");
        String action = request.getParameter("action");
        
        if ("edit".equals(action)) {
            int taskId = Integer.parseInt(request.getParameter("id"));
            Task task = taskDAO.getTaskById(taskId, userId);
            request.setAttribute("task", task);
            request.getRequestDispatcher("addTask.jsp").forward(request, response);
            
        } else if ("delete".equals(action)) {
            int taskId = Integer.parseInt(request.getParameter("id"));
            notificationDAO.deleteNotificationsByTaskId(taskId);
            taskDAO.deleteTask(taskId, userId);
            response.sendRedirect("tasks");
            
        } else {
            List<Task> tasks = taskDAO.getTasksByUserId(userId);
            request.setAttribute("tasks", tasks);
            request.getRequestDispatcher("taskList.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login");
            return;
        }
        
        int userId = (int) session.getAttribute("userId");
        String action = request.getParameter("action");
        
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String subject = request.getParameter("subject");
        Date dueDate = Date.valueOf(request.getParameter("dueDate"));
        String taskStatus = request.getParameter("taskStatus");
        
        if ("create".equals(action)) {
            Task task = new Task(userId, title, description, subject, dueDate, taskStatus);
            boolean created = taskDAO.createTask(task);
            
            if (created) {
                String message = "Task \"" + title + "\" is due on " + dueDate;
                Notification notification = new Notification(task.getTaskId(), userId, message, dueDate);
                notificationDAO.createNotification(notification);
            }
            
        } else if ("update".equals(action)) {
            int taskId = Integer.parseInt(request.getParameter("taskId"));
            Task task = new Task(userId, title, description, subject, dueDate, taskStatus);
            task.setTaskId(taskId);
            taskDAO.updateTask(task);
            
            notificationDAO.deleteNotificationsByTaskId(taskId);
            String message = "Task \"" + title + "\" is due on " + dueDate;
            Notification notification = new Notification(taskId, userId, message, dueDate);
            notificationDAO.createNotification(notification);
        }
        
        response.sendRedirect("tasks");
    }
}