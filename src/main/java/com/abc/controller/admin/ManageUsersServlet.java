package com.abc.controller.admin;
import com.abc.dao.UserDAO; import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet; import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/users")
public class ManageUsersServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        String kw=req.getParameter("search");
        try {
            UserDAO dao=new UserDAO();
            req.setAttribute("userList",(kw!=null&&!kw.trim().isEmpty())?dao.searchUsers(kw.trim()):dao.getAllUsers());
            req.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(req,res);
        } catch(Exception e){req.setAttribute("error","Error: "+e.getMessage()); req.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(req,res);}
    }
}
