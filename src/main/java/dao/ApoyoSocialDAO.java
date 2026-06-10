package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import conexion.ConexionSQLServer;
import interfazDao.IApoyoSocialDAO;
import models.ApoyoSocial;

public class ApoyoSocialDAO implements IApoyoSocialDAO {

    @Override
    public boolean registrar(ApoyoSocial apoyo) {
        String sql = "INSERT INTO apoyos_sociales (paciente_id, donacion_nombre, fecha, detalle, responsable) VALUES (?, ?, ?, ?, ?)";
        try (Connection cn = ConexionSQLServer.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, apoyo.getPacienteId());
            ps.setString(2, apoyo.getDonacionNombre()); // <--- Ahora es String
            ps.setString(3, apoyo.getFecha());
            ps.setString(4, apoyo.getDetalle());
            ps.setString(5, apoyo.getResponsable());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<ApoyoSocial> listar() {
        List<ApoyoSocial> lista = new ArrayList<>();
        // CORRECCIÓN: La consulta debe ser un SELECT, no un INSERT
        String sql = "SELECT a.id, a.paciente_id, a.donacion_nombre, a.fecha, a.detalle, a.responsable, " +
                     "(p.nombres + ' ' + p.apellidos) as paciente " +
                     "FROM apoyos_sociales a " +
                     "INNER JOIN pacientes p ON a.paciente_id = p.id";

        try (Connection cn = ConexionSQLServer.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ApoyoSocial apoyo = new ApoyoSocial();
                apoyo.setId(rs.getInt("id"));
                apoyo.setPacienteId(rs.getInt("paciente_id"));
                // CORRECCIÓN: Obtenemos el texto de donacion_nombre
                apoyo.setDonacionNombre(rs.getString("donacion_nombre")); 
                apoyo.setPacienteNombre(rs.getString("paciente"));
                apoyo.setFecha(rs.getString("fecha"));
                apoyo.setDetalle(rs.getString("detalle"));
                apoyo.setResponsable(rs.getString("responsable"));
                lista.add(apoyo);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }

    @Override
    public boolean editar(ApoyoSocial apoyo) {
        String sql = "UPDATE apoyos_sociales SET paciente_id=?, donacion_nombre=?, fecha=?, detalle=?, responsable=? WHERE id=?";
        
        try (Connection cn = ConexionSQLServer.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, apoyo.getPacienteId());
            ps.setString(2, apoyo.getDonacionNombre());
            ps.setString(3, apoyo.getFecha());
            ps.setString(4, apoyo.getDetalle());
            ps.setString(5, apoyo.getResponsable());
            ps.setInt(6, apoyo.getId());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean eliminar(int id) {
        String sql = "DELETE FROM apoyos_sociales WHERE id = ?";
        try (Connection cn = ConexionSQLServer.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public ApoyoSocial buscarPorId(int id) {
        ApoyoSocial apoyo = null;
        String sql = "SELECT * FROM apoyos_sociales WHERE id = ?";
        
        try (Connection cn = ConexionSQLServer.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    apoyo = new ApoyoSocial();
                    apoyo.setId(rs.getInt("id"));
                    apoyo.setPacienteId(rs.getInt("paciente_id"));
                    apoyo.setDonacionNombre(rs.getString("donacion_nombre"));
                    apoyo.setFecha(rs.getString("fecha"));
                    apoyo.setDetalle(rs.getString("detalle"));
                    apoyo.setResponsable(rs.getString("responsable"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return apoyo;
    }
}