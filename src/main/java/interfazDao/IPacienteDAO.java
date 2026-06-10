package interfazDao;

import java.util.List;

import models.Paciente;

public interface IPacienteDAO {
	boolean registrar(Paciente paciente);
	boolean editar(Paciente paciente);
	boolean eliminar(int id);
    List<Paciente> listar();
	Paciente buscarPorDni(String dni);
}
