package dao;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import conexion.ConexionSQLServer;
import interfazDao.IMedicoDAO;
import models.Medico;

public class MedicoDAO implements IMedicoDAO {

	@Override
	public boolean registrar(Medico medico) {

        String sql = "{CALL sp_registrar_medico(?, ?, ?, ?, ?, ?)}";

        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {

            cs.setString(1, medico.getCmp());
            cs.setString(2, medico.getNombres());
            cs.setString(3, medico.getApellidos());
            cs.setString(4, medico.getEspecialidad());
            cs.setString(5, medico.getTelefono());
            cs.setString(6, medico.getCorreo());

            return cs.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
	}

	@Override
	public List<Medico> listar() {
		  List<Medico> lista = new ArrayList<>();
	        String sql = "{CALL sp_listar_medicos()}";

	        try (Connection cn = ConexionSQLServer.getConnection();
	             CallableStatement cs = cn.prepareCall(sql);
	             ResultSet rs = cs.executeQuery()) {

	            while (rs.next()) {
	                Medico medico = new Medico();
	                medico.setId(rs.getInt("id"));
	                medico.setCmp(rs.getString("cmp"));
	                medico.setNombres(rs.getString("nombres"));
	                medico.setApellidos(rs.getString("apellidos"));
	                medico.setEspecialidad(rs.getString("especialidad"));
	                medico.setTelefono(rs.getString("telefono"));
	                medico.setCorreo(rs.getString("correo"));
	                lista.add(medico);
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return lista;
	    
	}

	@Override
	public boolean editar(Medico medico) {
		String sql = "{CALL sp_editar_medico(?, ?, ?, ?, ?, ?, ?)}";

        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {

            cs.setInt(1, medico.getId());
            cs.setString(2, medico.getCmp());
            cs.setString(3, medico.getNombres());
            cs.setString(4, medico.getApellidos());
            cs.setString(5, medico.getEspecialidad());
            cs.setString(6, medico.getTelefono());
            cs.setString(7, medico.getCorreo());

            return cs.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
	}

	@Override
	public boolean eliminar(int id) {
	    Connection con = null;
	    boolean eliminado = false;
	    
	    // VALIDACIÓN PREVIA: Si el ID es 0 o negativo, el Servlet está enviando basura
	    if (id <= 0) {
	        System.out.println(">>> ERROR DAO: Se recibió un ID inválido: " + id);
	        return false;
	    }

	    try {
	        con = ConexionSQLServer.getConnection();
	        con.setAutoCommit(false);
	        System.out.println(">>> DAO: Iniciando eliminación del médico ID: " + id);

	        // 1. ELIMINAR CITAS
	        try (PreparedStatement ps1 = con.prepareStatement("DELETE FROM citas WHERE medico_id = ?")) {
	            ps1.setInt(1, id);
	            int citasBorradas = ps1.executeUpdate();
	            System.out.println(">>> DAO: Citas eliminadas: " + citasBorradas);
	        }

	        // 2. ELIMINAR MÉDICO
	        try (PreparedStatement ps2 = con.prepareStatement("DELETE FROM medicos WHERE id = ?")) {
	            ps2.setInt(1, id);
	            int filasMedico = ps2.executeUpdate();
	            System.out.println(">>> DAO: Filas de médico eliminadas: " + filasMedico);
	            
	            if (filasMedico > 0) {
	                eliminado = true;
	            }
	        }

	        con.commit();
	        System.out.println(">>> DAO: COMMIT ejecutado con éxito.");

	    } catch (SQLException e) {
	        System.out.println(">>> ERROR SQL: " + e.getMessage());
	        if (con != null) {
	            try { 
	                con.rollback(); 
	                System.out.println(">>> DAO: Se hizo ROLLBACK por error de SQL.");
	            } catch (SQLException ex) { ex.printStackTrace(); }
	        }
	        e.printStackTrace();
	    } finally {
	        if (con != null) {
	            try { con.close(); } catch (SQLException e) { e.printStackTrace(); }
	        }
	    }
	    return eliminado;
	}

	@Override
	public Medico buscarPorId(int id) {
		 String sql = "{CALL sp_buscar_medico_por_id(?)}";

	        try (Connection cn = ConexionSQLServer.getConnection();
	             CallableStatement cs = cn.prepareCall(sql)) {

	            cs.setInt(1, id);

	            try (ResultSet rs = cs.executeQuery()) {
	                if (rs.next()) {
	                    Medico medico = new Medico();
	                    medico.setId(rs.getInt("id"));
	                    medico.setCmp(rs.getString("cmp"));
	                    medico.setNombres(rs.getString("nombres"));
	                    medico.setApellidos(rs.getString("apellidos"));
	                    medico.setEspecialidad(rs.getString("especialidad"));
	                    medico.setTelefono(rs.getString("telefono"));
	                    medico.setCorreo(rs.getString("correo"));
	                    return medico;
	                }
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return null;
	}}
