package com.abc.controller;

import com.abc.dao.UserDAO;
import com.abc.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        // If already logged in, redirect to appropriate dashboard
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("loggedUser") != null) {
            String role = (String) session.getAttribute("role");
            if ("admin".equals(role)) {
                res.sendRedirect(req.getContextPath() + "/admin/dashboard");
            } else {
                res.sendRedirect(req.getContextPath() + "/customer/dashboard");
            }
            return;
        }
        // Show login form
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        // Null/empty check
        if (username == null || password == null
                || username.trim().isEmpty() || password.trim().isEmpty()) {
            req.setAttribute("error", "Username and password are required.");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, res);
            return;
        }

        username = username.trim();
        password = password.trim();

        try {
            UserDAO userDAO = new UserDAO();
            User    user    = userDAO.loginUser(username, password);

            if (user != null) {
                // Invalidate old session then create fresh one (prevents session fixation)
                HttpSession oldSession = req.getSession(false);
                if (oldSession != null) oldSession.invalidate();

                HttpSession session = req.getSession(true);
                session.setAttribute("loggedUser", user);
                session.setAttribute("userId",     user.getUserId());
                session.setAttribute("role",        user.getRole());
                session.setMaxInactiveInterval(30 * 60); // 30 min

                if ("admin".equals(user.getRole())) {
                    res.sendRedirect(req.getContextPath() + "/admin/dashboard");
                } else {
                    res.sendRedirect(req.getContextPath() + "/customer/dashboard");
                }
            } else {
                req.setAttribute("error", "Invalid username or password. Please try again.");
                req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, res);
            }

        } catch (Exception e) {
            req.setAttribute("error", "System error: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, res);
        }
    }
}
