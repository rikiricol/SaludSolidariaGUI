package dao;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import conexion.ConexionSQLServer;
import interfazDao.IPacienteDAO;
import models.Paciente;

public class PacienteDAO implements IPacienteDAO  {
	
	

	@Override
    public boolean registrar(Paciente paciente) {
        // Asegúrate de usar el esquema dbo. y que la DB en la conexión sea SaludSolidariaDB
        String sql = "{CALL dbo.sp_registrar_paciente(?, ?, ?, ?, ?, ?, ?, ?)}";
        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {
            
            cs.setString(1, paciente.getDni());
            cs.setString(2, paciente.getNombres());
            cs.setString(3, paciente.getApellidos());
            cs.setString(4, paciente.getFechaNacimiento());
            cs.setString(5, paciente.getGenero());
            cs.setString(6, paciente.getTelefono());
            cs.setString(7, paciente.getDireccion());
            cs.setBoolean(8, paciente.isVulnerable());

            return cs.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

	@Override
	public List<Paciente> listar() {
		 List<Paciente> lista = new ArrayList<>();
	        String sql = "{CALL sp_listar_pacientes()}";

	        try (Connection cn = ConexionSQLServer.getConnection();
	             CallableStatement cs = cn.prepareCall(sql);
	             ResultSet rs = cs.executeQuery()) {

	            while (rs.next()) {
	                Paciente paciente = new Paciente();
	                paciente.setId(rs.getInt("id"));
	                paciente.setDni(rs.getString("dni"));
	                paciente.setNombres(rs.getString("nombres"));
	                paciente.setApellidos(rs.getString("apellidos"));
	                paciente.setFechaNacimiento(rs.getString("fecha_nacimiento"));
	                paciente.setGenero(rs.getString("genero"));
	                paciente.setTelefono(rs.getString("telefono"));
	                paciente.setDireccion(rs.getString("direccion"));
	                paciente.setVulnerable(rs.getBoolean("vulnerable"));
	                lista.add(paciente);
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return lista;
	    
	}

	@Override
    public boolean editar(Paciente paciente) {
        // CORRECCIÓN: sp_editar_paciente suele recibir el ID primero + 8 campos = 9 parámetros
        String sql = "{CALL dbo.sp_editar_paciente(?, ?, ?, ?, ?, ?, ?, ?, ?)}";
        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {
            
            cs.setInt(1, paciente.getId());
            cs.setString(2, paciente.getDni());
            cs.setString(3, paciente.getNombres());
            cs.setString(4, paciente.getApellidos());
            cs.setString(5, paciente.getFechaNacimiento());
            cs.setString(6, paciente.getGenero());
            cs.setString(7, paciente.getTelefono());
            cs.setString(8, paciente.getDireccion());
            cs.setBoolean(9, paciente.isVulnerable());

            return cs.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
	
	@Override
	public boolean eliminar(int id) {
		 String sql = "{CALL sp_eliminar_paciente(?)}";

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
	public Paciente buscarPorDni(String dni) {
	    String sql = "SELECT id, dni, nombres, apellidos FROM pacientes WHERE dni = ?";
	    
	    try (Connection cn = ConexionSQLServer.getConnection();
	         PreparedStatement ps = cn.prepareStatement(sql)) {
	        
	        ps.setString(1, dni);
	        System.out.println("Ejecutando búsqueda para DNI: " + dni); // Log de ayuda
	        
	        try (ResultSet rs = ps.executeQuery()) {
	            if (rs.next()) {
	                Paciente p = new Paciente();
	                p.setId(rs.getInt("id")); 
	                p.setDni(rs.getString("dni"));
	                p.setNombres(rs.getString("nombres"));
	                p.setApellidos(rs.getString("apellidos"));
	                System.out.println("Paciente encontrado: " + p.getNombres()); // Log de éxito
	                return p;
	            } else {
	                System.out.println("No se encontró ningún paciente con DNI: " + dni);
	            }
	        }
	    } catch (Exception e) {
	        System.err.println("Error crítico en buscarPorDni: " + e.getMessage());
	        e.printStackTrace();
	    }
	    return null;
	}
}