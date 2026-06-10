package dao;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import conexion.ConexionSQLServer;
import interfazDao.ICitaDAO;
import models.Cita;

public class CitaDAO implements ICitaDAO {

    @Override
    public boolean registrar(Cita cita) {
        String sql = "{CALL sp_registrar_cita(?, ?, ?, ?, ?, ?)}";
        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {
        	cs.setInt(1, cita.getPacienteId());
        	cs.setInt(2, cita.getMedicoId());
        	cs.setDate(3, cita.getFecha());
        	cs.setObject(4, cita.getHora()); 
        	cs.setString(5, cita.getEstado());
        	cs.setString(6, cita.getObservacion());
        	boolean result =  cs.executeUpdate() > 0;
        	System.out.println("result" + result);
            return result;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<Cita> listar() {
        List<Cita> lista = new ArrayList<>();
        // Asegúrate que tu SP 'sp_listar_citas' devuelva las columnas: 
        // id, paciente_id, medico_id, fecha, hora, estado, observacion, dni_paciente, paciente, medico
        String sql = "{CALL sp_listar_citas()}"; 

        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql);
             ResultSet rs = cs.executeQuery()) {

            while (rs.next()) {
                Cita cita = new Cita();
                cita.setId(rs.getInt("id"));
                cita.setPacienteId(rs.getInt("paciente_id"));
                cita.setMedicoId(rs.getInt("medico_id"));
                
                // --- NUEVOS MAPEOS PARA LA TABLA ---
                cita.setDniPaciente(rs.getString("dni_paciente")); // Para mostrar el DNI
                cita.setPacienteNombre(rs.getString("paciente"));    // Para mostrar Nombre Paciente
                cita.setMedicoNombre(rs.getString("medico"));      // Para mostrar Nombre Medico
                
                cita.setFecha(rs.getDate("fecha"));
                if (rs.getTime("hora") != null) {
                    cita.setHora(rs.getTime("hora"));
                }
                cita.setEstado(rs.getString("estado"));
                cita.setObservacion(rs.getString("observacion"));
                lista.add(cita);
            }
        } catch (Exception e) {
            System.err.println("Error en listar citas: " + e.getMessage());
            e.printStackTrace();
        }
        return lista;
    }

    @Override
    public Cita buscarPorId(int id) {
        String sql = "{CALL sp_buscar_cita_por_id(?)}";
        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {
            cs.setInt(1, id);
            try (ResultSet rs = cs.executeQuery()) {
                if (rs.next()) {
                    Cita cita = new Cita();
                    cita.setId(rs.getInt("id"));
                    cita.setPacienteId(rs.getInt("paciente_id"));
                    cita.setMedicoId(rs.getInt("medico_id"));
                    cita.setDniPaciente(rs.getString("dni_paciente"));
                    cita.setPacienteNombre(rs.getString("paciente"));
                    cita.setFecha(rs.getDate("fecha"));
                    
                    // Validación para evitar NullPointerException en LocalTime
                    java.sql.Time timeValue = rs.getTime("hora");
                    if (timeValue != null) {
                        cita.setHora(rs.getTime("hora"));
                    }
                    
                    cita.setEstado(rs.getString("estado"));
                    cita.setObservacion(rs.getString("observacion"));
                    return cita;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // --- MÉTODOS RESTANTES (Se mantienen igual) ---

    @Override
    public boolean existeHorarioOcupado(int medicoId, String fecha, String hora) {
        String sql = "{CALL sp_validar_horario_cita(?, ?, ?)}";
        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {
            cs.setInt(1, medicoId);
            cs.setString(2, fecha);
            cs.setString(3, hora);
            try (ResultSet rs = cs.executeQuery()) {
                if (rs.next()) return rs.getInt("total") > 0;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public boolean actualizarEstado(int id, String estado) {
        String sql = "{CALL sp_actualizar_estado_cita(?, ?)}";
        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {
            cs.setInt(1, id);
            cs.setString(2, estado);
            return cs.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    @Override
    public boolean editar(Cita cita) {
        String sql = "{CALL sp_editar_cita(?, ?, ?, ?, ?, ?, ?)}";
        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {
            cs.setInt(1, cita.getId());
            cs.setInt(2, cita.getPacienteId());
            cs.setInt(3, cita.getMedicoId());
          //  cs.setString(4, cita.getFecha());
         //   cs.setTime(5, java.sql.Time.valueOf(cita.getHora()));
            cs.setString(6, cita.getEstado());
            cs.setString(7, cita.getObservacion());
            return cs.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    @Override
    public boolean eliminar(int id) {
        String sql = "{CALL sp_eliminar_cita(?)}";
        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {
            cs.setInt(1, id);
            return cs.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }
    
    @Override
    public List<Cita> buscar(String texto) {
        List<Cita> lista = new ArrayList<>();
        String sql = "{CALL sp_buscar_citas(?)}"; 
        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {
            cs.setString(1, texto);
            try (ResultSet rs = cs.executeQuery()) {
                while (rs.next()) {
                    Cita cita = new Cita();
                    cita.setId(rs.getInt("id"));
                    cita.setPacienteNombre(rs.getString("paciente"));
                    cita.setMedicoNombre(rs.getString("medico"));
                //    cita.setFecha(rs.getString("fecha"));
                    cita.setEstado(rs.getString("estado"));
                    lista.add(cita);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }
}