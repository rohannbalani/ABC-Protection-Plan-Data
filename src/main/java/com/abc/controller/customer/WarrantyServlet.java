package com.abc.controller.customer;
import com.abc.dao.*; import com.abc.model.*;
import jakarta.servlet.*; import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*; import java.io.IOException;
import java.sql.Date; import java.time.*; import java.time.temporal.ChronoUnit;
import java.util.*;

/**
 * NEW FEATURE (Phase 3 / Step 5) - Warranty Status Tracker.
 * Shows a visual progress bar for the 5-year protection plan per device,
 * highlights expiring-soon devices, and shows claims used vs limit.
 */
@WebServlet("/customer/warranty")
public class WarrantyServlet extends HttpServlet {
    private static final int PLAN_YEARS=5;

    @Override
    protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        int userId=(int)req.getSession().getAttribute("userId");
        try {
            List<RegisteredProduct> products=new ProductDAO().getProductsByUser(userId);
            List<WarrantyInfo> list=new ArrayList<>();
            ClaimDAO cDao=new ClaimDAO();
            LocalDate today=LocalDate.now();
            for(RegisteredProduct rp:products) {
                LocalDate purchase=rp.getPurchaseDate().toLocalDate();
                LocalDate expiry=purchase.plusYears(PLAN_YEARS);
                long daysLeft=Math.max(0,ChronoUnit.DAYS.between(today,expiry));
                long totalDays=ChronoUnit.DAYS.between(purchase,expiry);
                long elapsed=ChronoUnit.DAYS.between(purchase,today);
                int pct=(int)Math.min(100,Math.max(0,(elapsed*100L)/totalDays));
                WarrantyInfo wi=new WarrantyInfo();
                wi.setProductName(rp.getProductName()); wi.setSerialNo(rp.getSerialNo());
                wi.setPurchaseDate(rp.getPurchaseDate()); wi.setExpiryDate(Date.valueOf(expiry));
                wi.setDaysRemaining(daysLeft); wi.setPercentUsed(pct);
                wi.setClaimCount(cDao.countClaims(rp.getRegId()));
                list.add(wi);
            }
            req.setAttribute("warrantyList",list);
            req.getRequestDispatcher("/WEB-INF/views/customer/warranty.jsp").forward(req,res);
        } catch(Exception e){
            req.setAttribute("error","Error: "+e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/customer/warranty.jsp").forward(req,res);
        }
    }
}
