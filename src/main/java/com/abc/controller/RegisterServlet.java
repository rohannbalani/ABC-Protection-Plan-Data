package com.abc.controller;
import com.abc.dao.UserDAO; import com.abc.model.User;
import jakarta.servlet.*; import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*; import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req,res);
    }
    @Override
    protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException {
        String username =req.getParameter("username").trim();
        String password =req.getParameter("password").trim();
        String fullName =req.getParameter("fullName").trim();
        String email    =req.getParameter("email").trim();
        String cellphone=req.getParameter("cellphone").trim();
        String address  =req.getParameter("address")!=null?req.getParameter("address").trim():"";
        String error=null;
        if(username.length()<3)                                        error="Username must be at least 3 characters.";
        else if(password.length()<6)                                   error="Password must be at least 6 characters.";
        else if(fullName.isEmpty())                                    error="Full name is required.";
        else if(!email.matches("^[\\w.-]+@[\\w.-]+\\.[a-zA-Z]{2,}$")) error="Invalid email format.";
        else if(!cellphone.matches("\\d{10,15}"))                    error="Cellphone must be 10-15 digits.";
        if(error!=null) {
            req.setAttribute("error",error);
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req,res); return;
        }
        try {
            if(new UserDAO().registerUser(new User(username,password,fullName,email,cellphone,address))) {
                req.setAttribute("success","Account created! Please log in.");
                req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req,res);
            } else {
                req.setAttribute("error","Registration failed. Username or email may already exist.");
                req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req,res);
            }
        } catch(Exception e) {
            req.setAttribute("error","Error: "+e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req,res);
        }
    }
}
