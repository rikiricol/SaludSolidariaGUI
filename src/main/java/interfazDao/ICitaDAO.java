package interfazDao;

import java.time.LocalTime;
import java.util.List;

import models.Cita;

public interface ICitaDAO {
		boolean registrar(Cita cita);
	    boolean editar(Cita cita);
	    boolean eliminar(int id);
	    Cita buscarPorId(int id);
	    boolean existeHorarioOcupado(int medicoId, String fecha, String string);
	    boolean actualizarEstado(int id, String estado);
	    List<Cita> listar();
	    List<Cita> buscar(String texto);
}
