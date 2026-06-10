package servlet;

import java.io.IOException;

import dao.DAOFactory;
import dao.UsuarioDAO;
import interfazDao.IUsuarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Usuario;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private final IUsuarioDAO usuarioDAO = DAOFactory.getUsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	 String usuario = request.getParameter("usuario");
         String clave = request.getParameter("clave");

         Usuario user = usuarioDAO.validar(usuario, clave);

         if (user != null) {
             HttpSession session = request.getSession();
             session.setAttribute("usuario", user);

             String rol = user.getRol();

             if ("ADMIN".equalsIgnoreCase(rol)) {
                 response.sendRedirect("dashboard");
                 return;
             }

             if ("RECEPCION".equalsIgnoreCase(rol)) {
                 response.sendRedirect("dashboard");
                 return;
             }

             if ("TRABAJO_SOCIAL".equalsIgnoreCase(rol)) {
                 response.sendRedirect("dashboard");
                 return;
             }

             if ("MEDICO".equalsIgnoreCase(rol)) {
                 response.sendRedirect("dashboard");
                 return;
             }

             response.sendRedirect("dashboard");
             return;
         }

         request.setAttribute("error", "Usuario o clave incorrectos");
         request.getRequestDispatcher("/views/login.jsp").forward(request, response);
    }
}
