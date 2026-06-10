package interfazDao;

import java.util.List;

import models.Usuario;

public interface IUsuarioDAO {
	Usuario validar(String usuario, String clave);
    boolean registrar(Usuario usuario);
    boolean editar(Usuario usuario);
    boolean eliminar(int id);
    Usuario buscarPorId(int id);
    List<Usuario> listar();
}
