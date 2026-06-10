package servlet;

import java.io.IOException;
import dao.DAOFactory;
import interfazDao.IApoyoSocialDAO;
import interfazDao.IDonacionDAO;
import interfazDao.IPacienteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.ApoyoSocial;
import util.AuthUtil;

@WebServlet("/apoyos")
public class ApoyoSocialServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final IApoyoSocialDAO apoyoDAO = DAOFactory.getApoyoSocialDAO();
    private final IPacienteDAO pacienteDAO = DAOFactory.getPacienteDAO();
    private final IDonacionDAO donacionDAO = DAOFactory.getDonacionDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (!AuthUtil.validarAcceso(session, response, "ADMIN", "TRABAJO_SOCIAL")) {
            return;
        }

        models.Usuario user = (models.Usuario) session.getAttribute("usuario");
        String rol = user.getRol();

        request.setAttribute("pageTitle", "Módulo de Apoyo Social");
        request.setAttribute("puedeRegistrar", rol.equals("ADMIN") || rol.equals("TRABAJO_SOCIAL"));
        request.setAttribute("puedeEditar", rol.equals("ADMIN") || rol.equals("TRABAJO_SOCIAL"));
        request.setAttribute("puedeEliminar", rol.equals("ADMIN"));

        String accion = request.getParameter("accion");

        if ("buscar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("apoyoEditar", apoyoDAO.buscarPorId(id));
        }

        if ("eliminar".equals(accion)) {
            if (!rol.equals("ADMIN")) {
                response.sendRedirect("apoyos?msg=sinpermiso");
                return;
            }
            int id = Integer.parseInt(request.getParameter("id"));
            boolean ok = apoyoDAO.eliminar(id);
            response.sendRedirect("apoyos?msg=" + (ok ? "eliminado" : "error"));
            return;
        }

        request.setAttribute("apoyos", apoyoDAO.listar());
        request.setAttribute("pacientes", pacienteDAO.listar());
        request.setAttribute("donaciones", donacionDAO.listar());

        request.getRequestDispatcher("/views/apoyos.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (!AuthUtil.validarAcceso(session, response, "ADMIN", "TRABAJO_SOCIAL")) {
            return;
        }

        String accion = request.getParameter("accion");
        ApoyoSocial apoyo = new ApoyoSocial();
        
        if ("editar".equals(accion)) {
            String idStr = request.getParameter("id");
            if(idStr != null) apoyo.setId(Integer.parseInt(idStr));
        }
        
        // Capturamos el ID del paciente
        apoyo.setPacienteId(Integer.parseInt(request.getParameter("pacienteId")));
        
        // CORRECCIÓN: Eliminamos la línea de donacionId y capturamos el texto
        String donacionText = request.getParameter("donacionDescripcion");
        apoyo.setDonacionNombre(donacionText);
        
        apoyo.setFecha(request.getParameter("fecha"));
        apoyo.setDetalle(request.getParameter("detalle"));
        apoyo.setResponsable(request.getParameter("responsable"));

        boolean ok;
        if ("editar".equals(accion)) {
            ok = apoyoDAO.editar(apoyo);
            response.sendRedirect("apoyos?msg=" + (ok ? "editado" : "error"));
        } else {
            ok = apoyoDAO.registrar(apoyo);
            response.sendRedirect("apoyos?msg=" + (ok ? "ok" : "error"));
        }
    }
}