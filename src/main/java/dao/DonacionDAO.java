package dao;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

import conexion.ConexionSQLServer;
import interfazDao.IDonacionDAO;
import models.Donacion;

public class DonacionDAO implements IDonacionDAO{

	@Override
	public boolean registrar(Donacion donacion) {
		String sql = "{CALL sp_registrar_donacion(?, ?, ?, ?, ?, ?)}";

        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {

            cs.setString(1, donacion.getDonante());
            cs.setString(2, donacion.getTipo());
            cs.setString(3, donacion.getDescripcion());

            if (donacion.getMonto() == null) {
                cs.setNull(4, Types.DECIMAL);
            } else {
                cs.setDouble(4, donacion.getMonto());
            }

            if (donacion.getCantidad() == null) {
                cs.setNull(5, Types.INTEGER);
            } else {
                cs.setInt(5, donacion.getCantidad());
            }

            cs.setString(6, donacion.getFecha());

            return cs.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
	}

	@Override
	public List<Donacion> listar() {
		 List<Donacion> lista = new ArrayList<>();
	        String sql = "{CALL sp_listar_donaciones()}";

	        try (Connection cn = ConexionSQLServer.getConnection();
	             CallableStatement cs = cn.prepareCall(sql);
	             ResultSet rs = cs.executeQuery()) {

	            while (rs.next()) {
	                Donacion donacion = new Donacion();
	                donacion.setId(rs.getInt("id"));
	                donacion.setDonante(rs.getString("donante"));
	                donacion.setTipo(rs.getString("tipo"));
	                donacion.setDescripcion(rs.getString("descripcion"));
	                donacion.setEstado(rs.getString("estado"));

	                double monto = rs.getDouble("monto");
	                if (!rs.wasNull()) {
	                    donacion.setMonto(monto);
	                }

	                int cantidad = rs.getInt("cantidad");
	                if (!rs.wasNull()) {
	                    donacion.setCantidad(cantidad);
	                }

	                donacion.setFecha(rs.getString("fecha"));
	                lista.add(donacion);
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return lista;
	    
	}

	@Override
	public boolean editar(Donacion donacion) {
		String sql = "{CALL sp_editar_donacion(?, ?, ?, ?, ?, ?, ?)}";

        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {

            cs.setInt(1, donacion.getId());
            cs.setString(2, donacion.getDonante());
            cs.setString(3, donacion.getTipo());
            cs.setString(4, donacion.getDescripcion());

            if (donacion.getMonto() == null) {
                cs.setNull(5, Types.DECIMAL);
            } else {
                cs.setDouble(5, donacion.getMonto());
            }

            if (donacion.getCantidad() == null) {
                cs.setNull(6, Types.INTEGER);
            } else {
                cs.setInt(6, donacion.getCantidad());
            }

            cs.setString(7, donacion.getFecha());

            return cs.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
	}

	@Override
	public boolean eliminar(int id) {
		String sql = "{CALL sp_eliminar_donacion(?)}";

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
	public Donacion buscarPorId(int id) {
		String sql = "{CALL sp_buscar_donacion_por_id(?)}";

        try (Connection cn = ConexionSQLServer.getConnection();
             CallableStatement cs = cn.prepareCall(sql)) {

            cs.setInt(1, id);

            try (ResultSet rs = cs.executeQuery()) {
                if (rs.next()) {
                    Donacion donacion = new Donacion();
                    donacion.setId(rs.getInt("id"));
                    donacion.setDonante(rs.getString("donante"));
                    donacion.setTipo(rs.getString("tipo"));
                    donacion.setDescripcion(rs.getString("descripcion"));

                    double monto = rs.getDouble("monto");
                    if (!rs.wasNull()) {
                        donacion.setMonto(monto);
                    }

                    int cantidad = rs.getInt("cantidad");
                    if (!rs.wasNull()) {
                        donacion.setCantidad(cantidad);
                    }

                    donacion.setFecha(rs.getString("fecha"));
                    return donacion;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
	}

	@Override
	public boolean cambiarEstado(int id, String estado) {
	    String sql = "{CALL sp_actualizar_estado_donacion(?, ?)}";
	    try (Connection cn = ConexionSQLServer.getConnection();
	         CallableStatement cs = cn.prepareCall(sql)) {
	        cs.setInt(1, id);
	        cs.setString(2, estado);
	        return cs.executeUpdate() > 0;
	    } catch (Exception e) {
	        e.printStackTrace();
	        return false;
	    }
	}}