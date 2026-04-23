package com.abc.controller.admin;

import com.abc.dao.ClaimDAO;
import com.abc.dao.ProductDAO;
import com.abc.dao.UserDAO;
import com.abc.model.Claim;
import com.abc.model.RegisteredProduct;
import com.abc.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

/**
 * NEW FEATURE (Phase 3 / Step 5):
 * Analytics Dashboard for Admin.
 * Shows claim approval rate, top claimed devices,
 * monthly claim trends, and customer activity stats.
 */
@WebServlet("/admin/analytics")
public class AnalyticsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        try {
            ClaimDAO   claimDAO   = new ClaimDAO();
            ProductDAO productDAO = new ProductDAO();
            UserDAO    userDAO    = new UserDAO();

            List<Claim> allClaims = claimDAO.getAllClaims();

            // --- Counts by status ---
            long pending  = allClaims.stream().filter(c -> "pending".equals(c.getStatus())).count();
            long approved = allClaims.stream().filter(c -> "approved".equals(c.getStatus())).count();
            long rejected = allClaims.stream().filter(c -> "rejected".equals(c.getStatus())).count();
            long total    = allClaims.size();

            // --- Approval rate ---
            int approvalRate = total > 0 ? (int) ((approved * 100L) / total) : 0;
            int rejectionRate = total > 0 ? (int) ((rejected * 100L) / total) : 0;

            // --- Claims per product name (top claimed devices) ---
            Map<String, Integer> claimsPerProduct = new LinkedHashMap<>();
            for (Claim c : allClaims) {
                String name = c.getProductName() != null ? c.getProductName() : "Unknown";
                claimsPerProduct.merge(name, 1, Integer::sum);
            }
            // Sort descending by count
            List<Map.Entry<String, Integer>> topProducts = new ArrayList<>(claimsPerProduct.entrySet());
            topProducts.sort((a, b) -> b.getValue() - a.getValue());
            if (topProducts.size() > 5) topProducts = topProducts.subList(0, 5);

            // --- Claims per customer ---
            Map<String, Integer> claimsPerCustomer = new LinkedHashMap<>();
            for (Claim c : allClaims) {
                String uname = c.getUsername() != null ? c.getUsername() : "Unknown";
                claimsPerCustomer.merge(uname, 1, Integer::sum);
            }
            List<Map.Entry<String, Integer>> topCustomers = new ArrayList<>(claimsPerCustomer.entrySet());
            topCustomers.sort((a, b) -> b.getValue() - a.getValue());
            if (topCustomers.size() > 5) topCustomers = topCustomers.subList(0, 5);

            // --- Devices with all 3 claims used ---
            int devicesAtLimit = productDAO.countDevicesAtClaimLimit();

            // --- Summary stats ---
            req.setAttribute("totalClaims",    total);
            req.setAttribute("pending",        pending);
            req.setAttribute("approved",       approved);
            req.setAttribute("rejected",       rejected);
            req.setAttribute("approvalRate",   approvalRate);
            req.setAttribute("rejectionRate",  rejectionRate);
            req.setAttribute("topProducts",    topProducts);
            req.setAttribute("topCustomers",   topCustomers);
            req.setAttribute("totalUsers",     userDAO.countUsers());
            req.setAttribute("totalDevices",   productDAO.countRegisteredProducts());
            req.setAttribute("devicesAtLimit", devicesAtLimit);

            req.getRequestDispatcher("/WEB-INF/views/admin/analytics.jsp").forward(req, res);

        } catch (Exception e) {
            req.setAttribute("error", "Error loading analytics: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/admin/analytics.jsp").forward(req, res);
        }
    }
}
