package servlet;

import java.io.IOException;
import dao.DAOFactory;
import interfazDao.IUsuarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Usuario;
import util.AuthUtil;

@WebServlet("/usuarios")
public class UsuarioServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final IUsuarioDAO usuarioDAO = DAOFactory.getUsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        // 1. Seguridad: Solo el ADMINISTRADOR puede ver o gestionar usuarios
        if (!AuthUtil.validarAcceso(session, response, "ADMIN")) {
            return;
        }

        // 2. Metadatos para la vista
        request.setAttribute("pageTitle", "Gestión de Usuarios");
        request.setAttribute("pageDescription", "Administración de cuentas de acceso y niveles de permisos.");
        request.setAttribute("currentPage", "usuarios");

        String accion = request.getParameter("accion");

        if ("buscar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("usuarioEditar", usuarioDAO.buscarPorId(id));
        }

        if ("eliminar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            
            // Protección opcional: Evitar que el ADMIN se borre a sí mismo
            Usuario actual = (Usuario) session.getAttribute("usuario");
            if (actual != null && actual.getId() == id) {
                response.sendRedirect("usuarios?msg=error");
                return;
            }

            boolean ok = usuarioDAO.eliminar(id);
            response.sendRedirect("usuarios?msg=" + (ok ? "eliminado" : "error"));
            return;
        }

        // 3. Listar y despachar
        request.setAttribute("usuarios", usuarioDAO.listar());
        request.getRequestDispatcher("/views/usuarios.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (!AuthUtil.validarAcceso(session, response, "ADMIN")) {
            return;
        }

        String accion = request.getParameter("accion");
        
        // Mapeo del objeto Usuario
        Usuario usuario = new Usuario();
        if ("editar".equals(accion)) {
            usuario.setId(Integer.parseInt(request.getParameter("id")));
        }
        
        usuario.setUsuario(request.getParameter("usuario"));
        usuario.setClave(request.getParameter("clave"));
        usuario.setRol(request.getParameter("rol"));

        boolean ok;
        if ("editar".equals(accion)) {
            ok = usuarioDAO.editar(usuario);
            response.sendRedirect("usuarios?msg=" + (ok ? "editado" : "error"));
        } else {
            ok = usuarioDAO.registrar(usuario);
            response.sendRedirect("usuarios?msg=" + (ok ? "ok" : "error"));
        }
    }
}