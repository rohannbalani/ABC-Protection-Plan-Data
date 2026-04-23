package com.abc.controller.customer;

import com.abc.dao.ClaimDAO;
import com.abc.dao.ProductDAO;
import com.abc.model.Claim;
import com.abc.model.RegisteredProduct;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.*;
import java.util.stream.Collectors;

@WebServlet("/customer/dashboard")
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int userId = (int) req.getSession().getAttribute("userId");

        try {
            ProductDAO productDAO = new ProductDAO();
            ClaimDAO   claimDAO  = new ClaimDAO();

            List<RegisteredProduct> products = productDAO.getProductsByUser(userId);

            // Build product -> claims map
            Map<RegisteredProduct, List<Claim>> productClaimsMap = new LinkedHashMap<>();
            List<Claim> allClaims = new ArrayList<>();

            for (RegisteredProduct rp : products) {
                List<Claim> claims = claimDAO.getClaimsByProduct(rp.getRegId());
                // attach product name to each claim for activity feed
                for (Claim c : claims) c.setProductName(rp.getProductName());
                productClaimsMap.put(rp, claims);
                allClaims.addAll(claims);
            }

            // Stat card values
            long totalClaims    = allClaims.size();
            long approvedClaims = allClaims.stream()
                    .filter(c -> "approved".equals(c.getStatus())).count();
            long pendingClaims  = allClaims.stream()
                    .filter(c -> "pending".equals(c.getStatus())).count();

            // Devices expiring within 180 days
            LocalDate today = LocalDate.now();
            long expiring = products.stream().filter(rp -> {
                LocalDate exp = rp.getPurchaseDate().toLocalDate().plusYears(5);
                long days = ChronoUnit.DAYS.between(today, exp);
                return days >= 0 && days <= 180;
            }).count();

            // Recent activity: last 5 claims sorted newest first
            List<Claim> recentActivity = allClaims.stream()
                    .sorted((a, b) -> b.getSubmittedAt().compareTo(a.getSubmittedAt()))
                    .limit(5)
                    .collect(Collectors.toList());

            req.setAttribute("productClaimsMap",  productClaimsMap);
            req.setAttribute("totalDevices",       products.size());
            req.setAttribute("totalClaims",        totalClaims);
            req.setAttribute("approvedClaims",     approvedClaims);
            req.setAttribute("pendingClaims",      pendingClaims);
            req.setAttribute("expiringDevices",    expiring);
            req.setAttribute("recentActivity",     recentActivity);

            req.getRequestDispatcher("/WEB-INF/views/customer/dashboard.jsp").forward(req, res);

        } catch (Exception e) {
            req.setAttribute("error", "Error loading dashboard: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/customer/dashboard.jsp").forward(req, res);
        }
    }
}
