package com.abc.controller.admin;
import com.abc.dao.ClaimDAO; import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet; import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/updateClaim")
public class UpdateClaimServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        String cid=req.getParameter("claimId"); String status=req.getParameter("status");
        if(cid==null||status==null||(!status.equals("approved")&&!status.equals("rejected"))) {
            res.sendRedirect(req.getContextPath()+"/admin/claims?error=Invalid+request"); return;
        }
        try {
            new ClaimDAO().updateClaimStatus(Integer.parseInt(cid),status);
            res.sendRedirect(req.getContextPath()+"/admin/claims?success=Claim+"+status+"!");
        } catch(Exception e){res.sendRedirect(req.getContextPath()+"/admin/claims?error="+e.getMessage());}
    }
}
