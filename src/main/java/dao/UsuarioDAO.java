package dao;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import conexion.ConexionSQLServer;
import interfazDao.IUsuarioDAO;
import models.Usuario;

public class UsuarioDAO implements IUsuarioDAO{

	@Override
	public Usuario validar(String usuario, String clave) {
		String sql = "{CALL sp_validar_usuario(?, ?)}";

        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {

            cs.setString(1, usuario);
            cs.setString(2, clave);

            try (ResultSet rs = cs.executeQuery()) {
                if (rs.next()) {
                    Usuario u = new Usuario();
                    u.setId(rs.getInt("id"));
                    u.setUsuario(rs.getString("usuario"));
                    u.setClave(rs.getString("clave"));
                    u.setRol(rs.getString("rol"));
                    return u;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
	}

	@Override
	public boolean registrar(Usuario usuario) {
		 String sql = "{CALL sp_registrar_usuario(?, ?, ?)}";

	        try (Connection cn = ConexionSQLServer.getConnection();
	             CallableStatement cs = cn.prepareCall(sql)) {

	            cs.setString(1, usuario.getUsuario());
	            cs.setString(2, usuario.getClave());
	            cs.setString(3, usuario.getRol());

	            return cs.executeUpdate() > 0;
	        } catch (Exception e) {
	            e.printStackTrace();
	            return false;
	        }
	}

	@Override
	public List<Usuario> listar() {
		 List<Usuario> lista = new ArrayList<>();
	        String sql = "{CALL sp_listar_usuarios()}";

	        try (Connection cn = ConexionSQLServer.getConnection();
	             CallableStatement cs = cn.prepareCall(sql);
	             ResultSet rs = cs.executeQuery()) {

	            while (rs.next()) {
	                Usuario u = new Usuario();
	                u.setId(rs.getInt("id"));
	                u.setUsuario(rs.getString("usuario"));
	                u.setRol(rs.getString("rol"));
	                lista.add(u);
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return lista;
	}

	@Override
	public boolean editar(Usuario usuario) {
		String sql = "{CALL sp_editar_usuario(?, ?, ?, ?)}";

        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {

            cs.setInt(1, usuario.getId());
            cs.setString(2, usuario.getUsuario());
            cs.setString(3, usuario.getClave());
            cs.setString(4, usuario.getRol());

            return cs.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
	}

	@Override
	public boolean eliminar(int id) {
		 String sql = "{CALL sp_eliminar_usuario(?)}";

	        try (Connection cn = ConexionSQLServer.getConnection();
	             CallableStatement cs = cn.prepareCall(sql)) {

	            cs.setInt(1, id);
	            return cs.executeUpdate() > 0;
	        } catch (Exception e) {
	            e.printStackTrace();
	            return false;
	        }
	}

	@Override
	public Usuario buscarPorId(int id) {
		  String sql = "{CALL sp_buscar_usuario_por_id(?)}";

	        try (Connection cn = ConexionSQLServer.getConnection();
	             CallableStatement cs = cn.prepareCall(sql)) {

	            cs.setInt(1, id);

	            try (ResultSet rs = cs.executeQuery()) {
	                if (rs.next()) {
	                    Usuario u = new Usuario();
	                    u.setId(rs.getInt("id"));
	                    u.setUsuario(rs.getString("usuario"));
	                    u.setClave(rs.getString("clave"));
	                    u.setRol(rs.getString("rol"));
	                    return u;
	                }
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return null;
	}}
