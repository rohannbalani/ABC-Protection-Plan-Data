package com.abc.controller.admin;

import com.abc.dao.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        try {
            ClaimDAO   cDao = new ClaimDAO();
            req.setAttribute("totalUsers",    new UserDAO().countUsers());
            req.setAttribute("totalProducts", new ProductDAO().countRegisteredProducts());
            req.setAttribute("pendingClaims", cDao.countPendingClaims());
            req.setAttribute("totalClaims",   cDao.getAllClaims().size());
            req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(req, res);
        } catch (Exception e) {
            req.setAttribute("error", "Error: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(req, res);
        }
    }
}
