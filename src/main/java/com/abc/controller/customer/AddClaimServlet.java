package com.abc.controller.customer;
import com.abc.dao.*; import com.abc.model.RegisteredProduct;
import jakarta.servlet.*; import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*; import java.io.IOException;
import java.sql.Date; import java.time.LocalDate;

@WebServlet("/customer/addClaim")
public class AddClaimServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        String rid=req.getParameter("regId");
        if(rid==null){res.sendRedirect(req.getContextPath()+"/customer/dashboard");return;}
        try {
            int regId=Integer.parseInt(rid);
            if(new ClaimDAO().countClaims(regId)>=3) {
                res.sendRedirect(req.getContextPath()+"/customer/dashboard?error=Claim+limit+reached+(max+3+per+device)"); return;
            }
            RegisteredProduct rp=new ProductDAO().getProductById(regId);
            req.setAttribute("regId",regId);
            req.setAttribute("productName",rp!=null?rp.getProductName():"");
            req.setAttribute("serialNo",rp!=null?rp.getSerialNo():"");
            req.setAttribute("today",LocalDate.now().toString());
            req.getRequestDispatcher("/WEB-INF/views/customer/addClaim.jsp").forward(req,res);
        } catch(Exception e){req.setAttribute("error","Error: "+e.getMessage()); req.getRequestDispatcher("/WEB-INF/views/customer/addClaim.jsp").forward(req,res);}
    }
    @Override
    protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        String rid=req.getParameter("regId"); String ds=req.getParameter("dateOfClaim");
        String desc=req.getParameter("description");
        if(rid==null||ds==null||desc==null||desc.trim().length()<10) {
            res.sendRedirect(req.getContextPath()+"/customer/dashboard?error=Invalid+claim+data.+Description+must+be+at+least+10+chars."); return;
        }
        try {
            boolean ok=new ClaimDAO().addClaim(Integer.parseInt(rid),Date.valueOf(ds),desc.trim());
            res.sendRedirect(req.getContextPath()+(ok
                ?"/customer/dashboard?success=Claim+submitted!+Awaiting+admin+review."
                :"/customer/dashboard?error=Claim+limit+reached+(max+3+per+device)."));
        } catch(Exception e){res.sendRedirect(req.getContextPath()+"/customer/dashboard?error=Submit+error:+"+e.getMessage());}
    }
}
