package com.abc.controller.admin;
import com.abc.dao.ClaimDAO; import com.abc.model.Claim;
import jakarta.servlet.*; import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*; import java.io.IOException; import java.util.List;

@WebServlet("/admin/claims")
public class ManageClaimsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        try {
            List<Claim> list=new ClaimDAO().getAllClaims();
            long pending =list.stream().filter(c->"pending".equals(c.getStatus())).count();
            long approved=list.stream().filter(c->"approved".equals(c.getStatus())).count();
            long rejected=list.stream().filter(c->"rejected".equals(c.getStatus())).count();
            req.setAttribute("claimList",list); req.setAttribute("pendingCount",pending);
            req.setAttribute("approvedCount",approved); req.setAttribute("rejectedCount",rejected);
            req.getRequestDispatcher("/WEB-INF/views/admin/claims.jsp").forward(req,res);
        } catch(Exception e){req.setAttribute("error","Error: "+e.getMessage()); req.getRequestDispatcher("/WEB-INF/views/admin/claims.jsp").forward(req,res);}
    }
}
