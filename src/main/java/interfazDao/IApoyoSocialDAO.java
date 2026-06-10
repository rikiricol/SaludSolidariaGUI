package interfazDao;

import java.util.List;

import models.ApoyoSocial;

public interface IApoyoSocialDAO {
	boolean registrar(ApoyoSocial apoyo);
    boolean editar(ApoyoSocial apoyo);
    boolean eliminar(int id);
    ApoyoSocial buscarPorId(int id);
    List<ApoyoSocial> listar();

}
