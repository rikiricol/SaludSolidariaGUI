package servlet;

import java.io.IOException;
import dao.DAOFactory;
import interfazDao.IPacienteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Paciente;
import models.Usuario;
import util.AuthUtil;

@WebServlet("/pacientes")
public class PacienteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final IPacienteDAO pacienteDAO = DAOFactory.getPacienteDAO();

    
    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        System.out.println(">>> ¡TOMCAT LLEGÓ AL SERVLET PACIENTES! <<<");
        super.service(req, resp); 
    }
    
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (!AuthUtil.validarAcceso(session, response, "ADMIN", "RECEPCION", "TRABAJO_SOCIAL", "MEDICO")) {
            return;
        }

        // 1. Obtener rol del usuario para definir permisos de vista
        Usuario usuarioSesion = (Usuario) session.getAttribute("usuario");
        String rol = (usuarioSesion != null) ? usuarioSesion.getRol() : "";

        // 2. Configurar metadatos de la página
        request.setAttribute("pageTitle", "Gestión de Pacientes");
        request.setAttribute("pageDescription", "Mantenimiento del padrón de beneficiarios y pacientes.");
        request.setAttribute("currentPage", "pacientes");

        // 3. Definir permisos booleanos para el JSP (JSTL)
        boolean puedeRegistrar = rol.equals("ADMIN") || rol.equals("RECEPCION") || rol.equals("TRABAJO_SOCIAL");
        request.setAttribute("puedeRegistrar", puedeRegistrar);
        request.setAttribute("puedeEditar", puedeRegistrar);
        request.setAttribute("puedeEliminar", rol.equals("ADMIN"));

        // 4. Procesar acciones
        String accion = request.getParameter("accion");

        if ("buscar".equals(accion)) {
            String dni = (request.getParameter("dni"));
            request.setAttribute("pacienteEditar", pacienteDAO.buscarPorDni(dni));
        }

        if ("eliminar".equals(accion)) {
            if (!rol.equals("ADMIN")) {
                response.sendRedirect("pacientes?msg=sinpermiso");
                return;
            }
            int id = Integer.parseInt(request.getParameter("id"));
            boolean ok = pacienteDAO.eliminar(id);
            response.sendRedirect("pacientes?msg=" + (ok ? "eliminado" : "error"));
            return;
        }

        // 5. Listar y despachar
        request.setAttribute("pacientes", pacienteDAO.listar());
        request.getRequestDispatcher("/views/pacientes.jsp").forward(request, response);
    }
    
    

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
    
        HttpSession session = request.getSession(false);
        if (!AuthUtil.validarAcceso(session, response, "ADMIN", "RECEPCION", "TRABAJO_SOCIAL")) {
            return;
        }

        String accion = request.getParameter("accion");
        
        // Mapeo de objeto Paciente
        Paciente paciente = new Paciente();
        if ("editar".equals(accion)) {
            paciente.setId(Integer.parseInt(request.getParameter("id")));
        }
        
        paciente.setDni(request.getParameter("dni"));
        paciente.setNombres(request.getParameter("nombres"));
        paciente.setApellidos(request.getParameter("apellidos"));
        paciente.setFechaNacimiento(request.getParameter("fechaNacimiento"));
        paciente.setGenero(request.getParameter("genero"));
        paciente.setTelefono(request.getParameter("telefono"));
        paciente.setDireccion(request.getParameter("direccion"));
        paciente.setVulnerable(request.getParameter("vulnerable") != null);

        boolean ok;
        if ("editar".equals(accion)) {
            ok = pacienteDAO.editar(paciente);
            response.sendRedirect("pacientes?msg=" + (ok ? "editado" : "error"));
        } else {
            ok = pacienteDAO.registrar(paciente);
            response.sendRedirect("pacientes?msg=" + (ok ? "ok" : "error"));
        }
    }
}