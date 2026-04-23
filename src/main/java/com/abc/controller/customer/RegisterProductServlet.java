package com.abc.controller.customer;
import com.abc.dao.ProductDAO; import com.abc.model.ProductCatalog;
import jakarta.servlet.*; import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*; import java.io.IOException;
import java.sql.Date; import java.time.LocalDate; import java.util.List;

@WebServlet("/customer/registerProduct")
public class RegisterProductServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        try {
            List<ProductCatalog> catalog=new ProductDAO().getProductCatalog();
            req.setAttribute("productCatalog",catalog);
            req.setAttribute("today",LocalDate.now().toString());
            req.getRequestDispatcher("/WEB-INF/views/customer/registerProduct.jsp").forward(req,res);
        } catch(Exception e) {
            req.setAttribute("error","Could not load products: "+e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/customer/registerProduct.jsp").forward(req,res);
        }
    }
    @Override
    protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        int userId=(int)req.getSession().getAttribute("userId");
        String catIdStr=req.getParameter("catalogId");
        String serialNo=req.getParameter("serialNo").trim();
        String dateStr =req.getParameter("purchaseDate");
        if(catIdStr==null||catIdStr.isEmpty()||serialNo.isEmpty()||dateStr==null||dateStr.isEmpty()) {
            req.setAttribute("error","All fields are required."); doGet(req,res); return;
        }
        try {
            Date pd=Date.valueOf(dateStr);
            if(pd.after(new Date(System.currentTimeMillis()))) {
                req.setAttribute("error","Purchase date cannot be in the future."); doGet(req,res); return;
            }
            if(new ProductDAO().registerProduct(userId,Integer.parseInt(catIdStr),serialNo,pd)) {
                res.sendRedirect(req.getContextPath()+"/customer/dashboard?success=Device+registered+successfully!");
            } else { req.setAttribute("error","Registration failed."); doGet(req,res); }
        } catch(Exception e) { req.setAttribute("error","Error: "+e.getMessage()); doGet(req,res); }
    }
}
