package interfazDao;

import java.util.List;

import models.Donacion;

public interface IDonacionDAO{
	
		boolean registrar(Donacion donacion);
	    boolean editar(Donacion donacion);
	    boolean eliminar(int id);
	    Donacion buscarPorId(int id);
	    List<Donacion> listar();
	    public boolean cambiarEstado(int id, String estado);

}
