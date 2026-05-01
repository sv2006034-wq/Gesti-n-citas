package com.hospital.dao;

import com.hospital.modelo.Cita;
import com.hospital.modelo.Conexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CitaDAO {
    
    private Conexion conexion = new Conexion();
    
    public List<Cita> listarCitas() {
        List<Cita> lista = new ArrayList<>();
        String sql = "SELECT * FROM cita ORDER BY Fecha DESC, Hora DESC";

        try (Connection conn = conexion.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                Cita cita = new Cita();
                cita.setIdCita(rs.getInt("ID_cita"));
                cita.setFecha(rs.getString("Fecha"));
                cita.setHora(rs.getString("Hora"));
                cita.setMotivo(rs.getString("Motivo"));
                cita.setIdUsuarios(rs.getInt("ID_usuarios"));
                cita.setIdNotificacion(rs.getInt("ID_notificacion")); 
                cita.setNombre(rs.getString("Nombre"));
                cita.setApellido(rs.getString("Apellido"));
                cita.setEmail(rs.getString("Email"));
                cita.setTelefono(rs.getString("Telefono"));
                cita.setTipoDocumento(rs.getString("Tipo_Documento"));
                cita.setNumeroDocumento(rs.getString("Numero_Documento"));
                cita.setEstado(rs.getString("estado"));

                lista.add(cita);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }
    
    public List<Cita> obtenerCitasPorUsuario(int idUsuario) {
        List<Cita> lista = new ArrayList<>();
        String sql = "SELECT * FROM cita WHERE ID_usuarios = ? ORDER BY Fecha DESC, Hora DESC";

        try (Connection conn = conexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Cita cita = new Cita();
                    cita.setIdCita(rs.getInt("ID_cita"));
                    cita.setFecha(rs.getString("Fecha"));
                    cita.setHora(rs.getString("Hora"));
                    cita.setMotivo(rs.getString("Motivo"));
                    cita.setNombre(rs.getString("Nombre"));
                    cita.setApellido(rs.getString("Apellido"));
                    cita.setIdUsuarios(rs.getInt("ID_usuarios")); 
                    cita.setNombre(rs.getString("Nombre"));
                    cita.setApellido(rs.getString("Apellido"));
                    cita.setEdad(rs.getInt("Edad"));
                    cita.setNumeroDocumento(rs.getString("Numero_Documento"));
                    cita.setEstado(rs.getString("estado"));
                    String estadoBD = rs.getString("estado");                    
                    cita.setEstado(estadoBD != null ? estadoBD : "Activa");
                    lista.add(cita);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }
    public Cita obtenerCitaPorId(int idCita) {
        Cita cita = null;
        String sql = "SELECT * FROM cita WHERE ID_cita = ?";
        
        try {
            Connection conn = conexion.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idCita);
            
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                cita = new Cita();
                cita.setIdCita(rs.getInt("ID_cita"));
                cita.setFecha(rs.getString("Fecha"));
                cita.setHora(rs.getString("Hora"));
                cita.setMotivo(rs.getString("Motivo"));
                cita.setIdUsuarios(rs.getInt("ID_usuarios"));
                cita.setIdNotificacion(rs.getInt("ID_notificacion"));
            }
            
            rs.close();
            ps.close();
            conn.close();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return cita;
    }

        public boolean agregarCita(Cita cita) {
    // Agregamos Tipo_Documento y Numero_Documento al final del INSERT
            String sql = "INSERT INTO cita (Fecha, Hora, Motivo, ID_usuarios, ID_notificacion, Nombre, Apellido, Edad, Telefono, Email, Tipo_Documento, Numero_Documento) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            try (Connection conn = conexion.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, cita.getFecha());
                ps.setString(2, cita.getHora());
                ps.setString(3, cita.getMotivo());
                ps.setInt(4, cita.getIdUsuarios());
                ps.setInt(5, cita.getIdNotificacion());
                ps.setString(6, cita.getNombre()); 
                ps.setString(7, cita.getApellido());
                ps.setInt(8, cita.getEdad());
                ps.setString(9, cita.getTelefono());
                ps.setString(10, cita.getEmail());
                ps.setString(11, cita.getTipoDocumento());
                ps.setString(12, cita.getNumeroDocumento());

                int resultado = ps.executeUpdate();
                return resultado > 0;
            } catch (SQLException e) {
                e.printStackTrace();
                return false;
            }
        }
    
   public boolean modificarCita(Cita cita) {
        String sql = "UPDATE cita SET Fecha=?, Hora=?, Motivo=? WHERE ID_cita=?";

        try (Connection conn = conexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, cita.getFecha());
            ps.setString(2, cita.getHora());
            ps.setString(3, cita.getMotivo());
            ps.setInt(4, cita.getIdCita()); 
            int resultado = ps.executeUpdate();

            if (resultado > 0) {
                System.out.println("Cita ID " + cita.getIdCita() + " actualizada con éxito (Solo campos editables).");
            } else {
                System.out.println("No se encontró la cita con ID " + cita.getIdCita());
            }

            return resultado > 0;

        } catch (SQLException e) {
            System.err.println("Error en modificarCita DAO: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
}

    public boolean cancelarCita(int id) {
        String sql = "UPDATE cita SET estado = 'Cancelada' WHERE ID_cita = ?";
        try (Connection conn = conexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean actualizarEstadoAtendido(int idCita) {
        String sql = "UPDATE cita SET estado = 'Atendida' WHERE ID_cita = ?";
        try (Connection conn = conexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idCita);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al cambiar estado a Atendida: " + e.getMessage());
            return false;
        }
    }

    public List<Cita> buscarCitasPorDocumento(String documento) {
        List<Cita> lista = new ArrayList<>();
        String sql = "SELECT * FROM cita WHERE Numero_Documento = ? ORDER BY Fecha DESC";
        try (Connection conn = conexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, documento.trim());
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Cita cita = new Cita();
                    cita.setIdCita(rs.getInt("ID_cita"));
                    cita.setFecha(rs.getString("Fecha"));
                    cita.setHora(rs.getString("Hora")); // Importante para el reporte
                    cita.setMotivo(rs.getString("Motivo"));
                    cita.setNombre(rs.getString("Nombre"));
                    cita.setApellido(rs.getString("Apellido"));
                    cita.setEdad(rs.getInt("Edad")); // Importante para el dashboard
                    cita.setNumeroDocumento(rs.getString("Numero_Documento"));
                    cita.setEstado(rs.getString("estado"));
                    lista.add(cita);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error en buscarCitasPorDocumento: " + e.getMessage());
        }
        return lista;
    }
}