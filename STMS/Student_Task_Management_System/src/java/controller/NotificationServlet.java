/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dao.NotificationDAO;
import model.Notification;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/notifications")
public class NotificationServlet extends HttpServlet {
    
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
        
        if ("read".equals(action)) {
            int notificationId = Integer.parseInt(request.getParameter("id"));
            notificationDAO.markAsRead(notificationId, userId);
            response.sendRedirect("notifications");
            
        } else if ("delete".equals(action)) {
            int notificationId = Integer.parseInt(request.getParameter("id"));
            notificationDAO.deleteNotification(notificationId, userId);
            response.sendRedirect("notifications");
            
        } else {
            List<Notification> notifications = notificationDAO.getNotificationsByUserId(userId);
            request.setAttribute("notifications", notifications);
            request.getRequestDispatcher("notification.jsp").forward(request, response);
        }
    }
}