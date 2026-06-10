package filter;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Usuario;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter extends HttpFilter {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doFilter(HttpServletRequest req, HttpServletResponse res, FilterChain chain) 
            throws IOException, ServletException {

        String contextPath = req.getContextPath();
        String uri = req.getRequestURI().substring(contextPath.length());

        // Agregamos /pacientesTest a la lista temporalmente para probar si el 405 desaparece
        boolean recursoPublico =
                uri.equals("/login") ||
                uri.equals("/logout") ||
                uri.equals("/") ||
                uri.equals("/index.jsp") ||
                uri.startsWith("/assets/") ||
                uri.startsWith("/css/") ||
                uri.startsWith("/js/");

        if (recursoPublico) {
            chain.doFilter(req, res);
            return;
        }

        HttpSession session = req.getSession(false);
        Usuario usuario = (session != null) ? (Usuario) session.getAttribute("usuario") : null;

        if (usuario == null) {
            res.sendRedirect(contextPath + "/login");
            return;
        }

        // Si hay usuario, permitimos que continúe al Servlet (PacienteServlet)
        chain.doFilter(req, res);
    }
}