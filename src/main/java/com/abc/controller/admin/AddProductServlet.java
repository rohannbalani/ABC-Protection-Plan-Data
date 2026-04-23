package com.abc.controller.admin;
import com.abc.dao.ProductDAO; import com.abc.model.ProductCatalog;
import jakarta.servlet.*; import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*; import java.io.IOException;

@WebServlet("/admin/addProduct")
public class AddProductServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        req.getRequestDispatcher("/WEB-INF/views/admin/addProduct.jsp").forward(req,res);
    }
    @Override
    protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        String name=req.getParameter("productName").trim();
        String model=req.getParameter("model").trim();
        String cat=req.getParameter("category").trim();
        String desc=req.getParameter("description").trim();
        if(name.isEmpty()){req.setAttribute("error","Product name required."); doGet(req,res); return;}
        try {
            ProductCatalog p=new ProductCatalog(); p.setProductName(name);
            p.setModel(model); p.setCategory(cat); p.setDescription(desc);
            if(new ProductDAO().addProductToCatalog(p))
                res.sendRedirect(req.getContextPath()+"/admin/products?success=Product+added+successfully!");
            else{req.setAttribute("error","Failed to add."); doGet(req,res);}
        } catch(Exception e){req.setAttribute("error","Error: "+e.getMessage()); doGet(req,res);}
    }
}
