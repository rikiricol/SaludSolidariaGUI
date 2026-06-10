package servlet;

import java.io.IOException;
import dao.DAOFactory;
import interfazDao.IDonacionDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Donacion;
import models.Usuario;
import util.AuthUtil;

@WebServlet("/donaciones")
public class DonacionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final IDonacionDAO donacionDAO = DAOFactory.getDonacionDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (!AuthUtil.validarAcceso(session, response, "ADMIN", "TRABAJO_SOCIAL")) {
            return;
        }

        // 1. Obtener el rol para definir permisos en la vista
        Usuario usuarioSesion = (Usuario) session.getAttribute("usuario");
        String rol = (usuarioSesion != null) ? usuarioSesion.getRol() : "";

        // 2. Configurar atributos de la página y permisos
        request.setAttribute("pageTitle", "Gestión de Donaciones");
        request.setAttribute("pageDescription", "Administración de ingresos de medicinas, insumos y fondos.");
        request.setAttribute("currentPage", "donaciones");

        // Definimos los booleanos que lee el JSP con JSTL
        request.setAttribute("puedeRegistrar", rol.equals("ADMIN") || rol.equals("TRABAJO_SOCIAL"));
        request.setAttribute("puedeEditar", rol.equals("ADMIN") || rol.equals("TRABAJO_SOCIAL"));
        request.setAttribute("puedeEliminar", rol.equals("ADMIN"));

        // 3. Manejo de Acciones (GET)
        String accion = request.getParameter("accion");

        // Acción: Buscar para editar
        if ("buscar".equals(accion)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                request.setAttribute("donacionEditar", donacionDAO.buscarPorId(id));
            } catch (NumberFormatException e) {
                System.out.println("Error de formato en ID buscar: " + e.getMessage());
            }
        }

        // NUEVA ACCIÓN: Cancelación Lógica
        if ("cancelar".equals(accion)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                // Cambia el estado a 'CANCELADA' sin borrar de la BD
                boolean ok = donacionDAO.cambiarEstado(id, "CANCELADA"); 
                response.sendRedirect("donaciones?msg=" + (ok ? "cancelada" : "error"));
                return;
            } catch (NumberFormatException e) {
                response.sendRedirect("donaciones?msg=error");
                return;
            }
        }

        // Acción: Eliminar Físicamente (Solo ADMIN)
        if ("eliminar".equals(accion)) {
            if (!rol.equals("ADMIN")) {
                response.sendRedirect("donaciones?msg=sinpermiso");
                return;
            }

            try {
                int id = Integer.parseInt(request.getParameter("id"));
                boolean ok = donacionDAO.eliminar(id);
                response.sendRedirect("donaciones?msg=" + (ok ? "eliminado" : "error"));
                return;
            } catch (NumberFormatException e) {
                response.sendRedirect("donaciones?msg=error");
                return;
            }
        }

        // 4. Cargar lista actualizada y despachar al JSP
        request.setAttribute("donaciones", donacionDAO.listar());
        request.getRequestDispatcher("/views/donaciones.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (!AuthUtil.validarAcceso(session, response, "ADMIN", "TRABAJO_SOCIAL")) {
            return;
        }

        String accion = request.getParameter("accion");

        // Creamos el objeto y mapeamos los campos comunes
        Donacion donacion = new Donacion();
        
        // Si es edición, capturamos el ID
        if ("editar".equals(accion)) {
            try {
                donacion.setId(Integer.parseInt(request.getParameter("id")));
            } catch (NumberFormatException e) {
                response.sendRedirect("donaciones?msg=error");
                return;
            }
        }
        
        donacion.setDonante(request.getParameter("donante"));
        donacion.setTipo(request.getParameter("tipo"));
        donacion.setDescripcion(request.getParameter("descripcion"));
        donacion.setFecha(request.getParameter("fecha"));
        // Por defecto las nuevas donaciones nacen como ACTIVAS
        donacion.setEstado("ACTIVA");

        // Manejo de valores numéricos opcionales (evita errores de parseo)
        String montoStr = request.getParameter("monto");
        String cantidadStr = request.getParameter("cantidad");

        if (montoStr != null && !montoStr.trim().isEmpty()) {
            try {
                donacion.setMonto(Double.parseDouble(montoStr));
            } catch (NumberFormatException e) {
                donacion.setMonto(0.0);
            }
        }
        
        if (cantidadStr != null && !cantidadStr.trim().isEmpty()) {
            try {
                donacion.setCantidad(Integer.parseInt(cantidadStr));
            } catch (NumberFormatException e) {
                donacion.setCantidad(0);
            }
        }

        boolean ok;
        if ("editar".equals(accion)) {
            ok = donacionDAO.editar(donacion);
            response.sendRedirect("donaciones?msg=" + (ok ? "editado" : "error"));
        } else {
            ok = donacionDAO.registrar(donacion);
            // El mensaje 'ok' dispara el modal de agradecimiento en el JSP
            response.sendRedirect("donaciones?msg=" + (ok ? "ok" : "error"));
        }
    }
}