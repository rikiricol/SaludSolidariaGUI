package servlet;

import java.io.IOException;

import dao.DAOFactory;
import interfazDao.IApoyoSocialDAO;
import interfazDao.ICitaDAO;
import interfazDao.IDonacionDAO;
import interfazDao.IMedicoDAO;
import interfazDao.IPacienteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import util.AuthUtil;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private final IPacienteDAO pacienteDAO = DAOFactory.getPacienteDAO();
    private final IMedicoDAO medicoDAO = DAOFactory.getMedicoDAO();
    private final ICitaDAO citaDAO = DAOFactory.getCitaDAO();
    private final IDonacionDAO donacionDAO = DAOFactory.getDonacionDAO();
    private final IApoyoSocialDAO apoyoDAO = DAOFactory.getApoyoSocialDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        // 1. Validación de acceso centralizada
        if (!AuthUtil.validarAcceso(session, response, "ADMIN", "RECEPCION", "TRABAJO_SOCIAL", "MEDICO")) {
            return;
        }

        // 2. Configuración de la vista (para que el JSP reciba estos datos)
        request.setAttribute("pageTitle", "Panel de Control");
        request.setAttribute("pageDescription", "Resumen general de las métricas del sistema Salud Solidaria.");
        request.setAttribute("currentPage", "dashboard");

        // 3. Obtención de estadísticas 
        // Usamos .size() de las listas por ahora, que es funcional y sencillo
        request.setAttribute("totalPacientes", pacienteDAO.listar().size());
        request.setAttribute("totalMedicos", medicoDAO.listar().size());
        request.setAttribute("totalCitas", citaDAO.listar().size());
        request.setAttribute("totalDonaciones", donacionDAO.listar().size());
        request.setAttribute("totalApoyos", apoyoDAO.listar().size());

        // 4. Redirección a la vista limpia
        request.getRequestDispatcher("/views/dashboard.jsp").forward(request, response);
    }
}