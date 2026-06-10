package servlet;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;
import java.util.List;
import dao.DAOFactory;
import interfazDao.ICitaDAO;
import interfazDao.IMedicoDAO;
import interfazDao.IPacienteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Cita;
import models.Paciente;
import util.AuthUtil;

@WebServlet("/citas")
public class CitaServlet extends HttpServlet {
    private final ICitaDAO citaDAO = DAOFactory.getCitaDAO();
    private final IMedicoDAO medicoDAO = DAOFactory.getMedicoDAO();
    private final IPacienteDAO pacienteDAO = DAOFactory.getPacienteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (!AuthUtil.validarAcceso(session, response, "ADMIN", "RECEPCION", "MEDICO")) {
            return;
        }

        String accion = request.getParameter("accion");
        
        if ("eliminar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            citaDAO.eliminar(id);
            response.sendRedirect("citas?msg=eliminado");
            return;
        }
        
        if ("atender".equals(accion)) {
            String idParam = request.getParameter("id");
            System.out.println(">>> ID recibido: [" + idParam + "]");  // ver en consola
            int id = Integer.parseInt(idParam.trim());
            citaDAO.actualizarEstado(id, "ATENDIDO");
            response.sendRedirect("citas?msg=atendido&id=" + id);
            return;
        }

        request.setAttribute("citas", citaDAO.listar());
        request.setAttribute("medicos", medicoDAO.listar()); 
        request.getRequestDispatcher("/views/citas.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            String mIdStr = request.getParameter("medicoId");
            String dni = request.getParameter("dni");
            String fechaElegida = request.getParameter("fecha");
            String horaElegida = request.getParameter("hora");
            String observacion = request.getParameter("observacion");

            // Validación de campos vacíos para evitar IllegalArgumentException
            if (fechaElegida == null || fechaElegida.isEmpty() || horaElegida == null || horaElegida.isEmpty()) {
                throw new Exception("Debe seleccionar un médico, fecha y hora válidos.");
            }

            Paciente paciente = pacienteDAO.buscarPorDni(dni);
            if (paciente == null) {
                throw new Exception("El paciente no existe.");
            }

            Cita cita = new Cita();
            cita.setPacienteId(paciente.getId());
            cita.setMedicoId(Integer.parseInt(mIdStr.trim()));
            cita.setFecha(Date.valueOf(fechaElegida)); // Aquí ya no fallará
            cita.setHora(Time.valueOf(horaElegida));    
            cita.setEstado("PENDIENTE");
            cita.setObservacion(observacion);

            boolean exito = citaDAO.registrar(cita);
            if (exito) {
                // Obtener el último id insertado para pasarlo al JS
                Cita ultima = citaDAO.listar().stream()
                    .reduce((a, b) -> b).orElse(null);
                int nuevoId = (ultima != null) ? ultima.getId() : 0;
                response.sendRedirect("citas?msg=registrado&citaId=" + nuevoId);
                
            } else {     
                throw new Exception("Error en la base de datos al registrar.");
            }
        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            request.setAttribute("medicos", medicoDAO.listar());
            request.setAttribute("citas", citaDAO.listar());
            request.getRequestDispatcher("/views/citas.jsp").forward(request, response);
        }
    }
}