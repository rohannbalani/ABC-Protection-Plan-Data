package com.abc.filter;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

/**
 * Security filter that protects /customer/* and /admin/* routes.
 * Only logged-in users can access these paths.
 * Also enforces role separation between customer and admin.
 */
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain) throws IOException, ServletException {

        HttpServletRequest  req  = (HttpServletRequest)  request;
        HttpServletResponse res  = (HttpServletResponse) response;

        HttpSession session  = req.getSession(false);
        boolean     loggedIn = (session != null && session.getAttribute("loggedUser") != null);
        String      role     = loggedIn ? (String) session.getAttribute("role") : "";
        String      uri      = req.getRequestURI();

        // Not logged in → redirect to login
        if (!loggedIn) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Customer trying to access admin pages → redirect to customer dashboard
        if (uri.contains("/admin/") && !"admin".equals(role)) {
            res.sendRedirect(req.getContextPath() + "/customer/dashboard");
            return;
        }

        // Admin trying to access customer pages → redirect to admin dashboard
        if (uri.contains("/customer/") && !"customer".equals(role)) {
            res.sendRedirect(req.getContextPath() + "/admin/dashboard");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}
