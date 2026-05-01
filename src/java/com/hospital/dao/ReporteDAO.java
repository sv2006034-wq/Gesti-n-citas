package com.hospital.dao;

import com.hospital.modelo.Reporte;
import com.hospital.modelo.Conexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReporteDAO {
    
    private Conexion conexion = new Conexion();

    public Reporte obtenerReportePorCita(int idCita) {
        String sql = "SELECT * FROM reportes WHERE ID_cita = ?";
        try (Connection conn = conexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, idCita);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearReporte(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public Reporte obtenerReportePorId(int idReporte) {
        String sql = "SELECT * FROM reportes WHERE id_reporte = ?";
        try (Connection conn = conexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, idReporte);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapearReporte(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean crearReporte(Reporte reporte) {
        String sql = "INSERT INTO reportes (ID_cita, diagnostico, tratamiento, observaciones) VALUES (?, ?, ?, ?)";
        try (Connection conn = conexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, reporte.getIdCita());
            ps.setString(2, reporte.getDiagnostico());
            ps.setString(3, reporte.getTratamiento());
            ps.setString(4, reporte.getObservaciones());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error en crearReporte: " + e.getMessage());
            return false;
        }
    }

    public boolean actualizarReporte(Reporte reporte) {
        String sql = "UPDATE reportes SET diagnostico=?, tratamiento=?, observaciones=? WHERE id_reporte=?";
        try (Connection conn = conexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, reporte.getDiagnostico());
            ps.setString(2, reporte.getTratamiento());
            ps.setString(3, reporte.getObservaciones());
            ps.setInt(4, reporte.getIdReporte());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Reporte> listarReportes() {
        List<Reporte> lista = new ArrayList<>();
        String sql = "SELECT * FROM reportes ORDER BY fecha_creacion DESC";
        try (Connection conn = conexion.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                lista.add(mapearReporte(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    private Reporte mapearReporte(ResultSet rs) throws SQLException {
        Reporte r = new Reporte();
        r.setIdReporte(rs.getInt("id_reporte"));
        r.setIdCita(rs.getInt("ID_cita"));
        r.setDiagnostico(rs.getString("diagnostico"));
        r.setTratamiento(rs.getString("tratamiento"));
        r.setObservaciones(rs.getString("observaciones"));
        r.setFechaCreacion(rs.getTimestamp("fecha_creacion"));
        return r;
    }
}