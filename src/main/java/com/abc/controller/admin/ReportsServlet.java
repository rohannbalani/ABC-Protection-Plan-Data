package com.abc.controller.admin;

import com.abc.dao.*;
import com.abc.model.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/admin/reports")
public class ReportsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        try {
            UserDAO    uDao = new UserDAO();
            ProductDAO pDao = new ProductDAO();
            ClaimDAO   cDao = new ClaimDAO();

            List<User> users = uDao.getAllUsers();
            Map<User, Map<RegisteredProduct, List<Claim>>> reportData = new LinkedHashMap<>();

            int totalDevices = 0;
            int totalClaims  = 0;

            for (User u : users) {
                List<RegisteredProduct> prods = pDao.getProductsByUser(u.getUserId());
                totalDevices += prods.size();
                Map<RegisteredProduct, List<Claim>> pm = new LinkedHashMap<>();
                for (RegisteredProduct rp : prods) {
                    List<Claim> claims = cDao.getClaimsByProduct(rp.getRegId());
                    totalClaims += claims.size();
                    pm.put(rp, claims);
                }
                reportData.put(u, pm);
            }

            req.setAttribute("reportData",        reportData);
            req.setAttribute("totalDevices",      totalDevices);
            req.setAttribute("totalClaimsReport", totalClaims);
            req.getRequestDispatcher("/WEB-INF/views/admin/reports.jsp").forward(req, res);
        } catch (Exception e) {
            req.setAttribute("error", "Error: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/admin/reports.jsp").forward(req, res);
        }
    }
}
