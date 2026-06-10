/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dao.TaskDAO;
import dao.NotificationDAO;
import model.Task;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    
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
        
        List<Task> upcomingTasks = taskDAO.getUpcomingTasks(userId);
        int pendingCount = taskDAO.getPendingTasksCount(userId);
        int unreadCount = notificationDAO.getUnreadCount(userId);
        
        request.setAttribute("upcomingTasks", upcomingTasks);
        request.setAttribute("pendingCount", pendingCount);
        request.setAttribute("unreadCount", unreadCount);
        
        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
}