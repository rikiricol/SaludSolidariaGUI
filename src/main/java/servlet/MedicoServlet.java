package servlet;

import java.io.IOException;
import dao.DAOFactory;
import interfazDao.IMedicoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Medico;
import models.Usuario;
import util.AuthUtil;

@WebServlet("/medicos")
public class MedicoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final IMedicoDAO medicoDAO = DAOFactory.getMedicoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (!AuthUtil.validarAcceso(session, response, "ADMIN", "RECEPCION")) {
            return;
        }

        Usuario usuarioSesion = (Usuario) session.getAttribute("usuario");
        String rol = (usuarioSesion != null) ? usuarioSesion.getRol() : "";

        // Metadatos para la cabecera
        request.setAttribute("pageTitle", "Gestión de Personal Médico");
        request.setAttribute("currentPage", "medicos");

        // Permisos
        request.setAttribute("puedeRegistrar", rol.equals("ADMIN") || rol.equals("RECEPCION"));
        request.setAttribute("puedeEditar", rol.equals("ADMIN") || rol.equals("RECEPCION"));
        request.setAttribute("puedeEliminar", rol.equals("ADMIN"));

        String accion = request.getParameter("accion");

        // ACCIÓN BUSCAR: Carga el médico para editar
        if ("buscar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Medico medico = medicoDAO.buscarPorId(id);
            request.setAttribute("medicoEditar", medico);
        }

        // ACCIÓN ELIMINAR: Ejecuta la transacción (Citas + Médico)
        if ("eliminar".equals(accion)) {
            if (!rol.equals("ADMIN")) {
                response.sendRedirect("medicos?msg=sinpermiso");
                return;
            }
            int id = Integer.parseInt(request.getParameter("id"));
            boolean ok = medicoDAO.eliminar(id);
            response.sendRedirect("medicos?msg=" + (ok ? "eliminado" : "error"));
            return;
        }

        request.setAttribute("medicos", medicoDAO.listar());
        request.getRequestDispatcher("/views/medicos.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        Medico medico = new Medico();
        
        if ("editar".equals(accion)) {
            medico.setId(Integer.parseInt(request.getParameter("id")));
        }
        
        medico.setCmp(request.getParameter("cmp"));
        medico.setNombres(request.getParameter("nombres"));
        medico.setApellidos(request.getParameter("apellidos"));
        medico.setEspecialidad(request.getParameter("especialidad"));
        medico.setTelefono(request.getParameter("telefono"));
        medico.setCorreo(request.getParameter("correo"));

        boolean ok;
        if ("editar".equals(accion)) {
            ok = medicoDAO.editar(medico);
            response.sendRedirect("medicos?msg=editado");
        } else {
            ok = medicoDAO.registrar(medico);
            response.sendRedirect("medicos?msg=registrado");
        }
    }
}