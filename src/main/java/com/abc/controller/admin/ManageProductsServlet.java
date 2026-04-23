package com.abc.controller.admin;

import com.abc.dao.ProductDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/products")
public class ManageProductsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String keyword  = req.getParameter("search");
        String category = req.getParameter("category");
        try {
            ProductDAO dao = new ProductDAO();
            req.setAttribute("catalogList", dao.searchProductCatalog(keyword, category));
            req.getRequestDispatcher("/WEB-INF/views/admin/products.jsp").forward(req, res);
        } catch (Exception e) {
            req.setAttribute("error", "Error loading products: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/admin/products.jsp").forward(req, res);
        }
    }
}
