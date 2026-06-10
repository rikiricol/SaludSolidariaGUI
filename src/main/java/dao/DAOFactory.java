package dao;

import interfazDao.IApoyoSocialDAO;
import interfazDao.ICitaDAO;
import interfazDao.IDonacionDAO;
import interfazDao.IMedicoDAO;
import interfazDao.IPacienteDAO;
import interfazDao.IUsuarioDAO;

public class DAOFactory {
	 public static IPacienteDAO getPacienteDAO() {
	        return new PacienteDAO();
	    }

	    public static IMedicoDAO getMedicoDAO() {
	        return new MedicoDAO();
	    }

	    public static ICitaDAO getCitaDAO() {
	        return new CitaDAO();
	    }

	    public static IDonacionDAO getDonacionDAO() {
	        return new DonacionDAO();
	    }

	    public static IApoyoSocialDAO getApoyoSocialDAO() {
	        return new ApoyoSocialDAO();
	    }

	    public static IUsuarioDAO getUsuarioDAO() {
	        return new UsuarioDAO();
	    }

}
