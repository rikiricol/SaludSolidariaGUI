package interfazDao;

import java.util.List;

import models.Medico;

public interface IMedicoDAO {
	boolean registrar(Medico medico);
    boolean editar(Medico medico);
    boolean eliminar(int id);
    Medico buscarPorId(int id);
    List<Medico> listar();
}
