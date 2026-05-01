package com.hospital.dao;

import com.hospital.modelo.Conexion;
import com.hospital.modelo.Usuario;
import com.hospital.modelo.Rol;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.security.MessageDigest;

public class UsuarioDAO {
    private Conexion cn = new Conexion();
    private Conexion conexion = new Conexion();

    // Método para encriptar contraseña con SHA-256
    public String encriptarSHA256(String texto) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(texto.getBytes("UTF-8"));
            StringBuilder hexString = new StringBuilder();

            for (byte b : hash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    // LISTAR todos los usuarios
    public List<Usuario> listarUsuarios() {
        List<Usuario> lista = new ArrayList<>();
        String sql = "SELECT ID_usuarios AS idUsuario, Nombre, Apellido, Cedula, Teléfono, Correo, Edad, Id_Especialidad, Id_rol, Contraseña FROM usuario";

        try (Connection conn = conexion.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                Usuario usuario = new Usuario();
                usuario.setIdUsuario(rs.getInt("idUsuario")); 
                usuario.setNombre(rs.getString("Nombre"));
                usuario.setApellido(rs.getString("Apellido"));
                usuario.setCedula(rs.getString("Cedula"));
                usuario.setTelefono(rs.getString("Teléfono"));
                usuario.setCorreo(rs.getString("Correo"));
                usuario.setEdad(rs.getInt("Edad"));
                usuario.setIdEspecialidad(rs.getInt("Id_Especialidad"));
                usuario.setIdRol(rs.getInt("Id_rol"));
                usuario.setContrasena(rs.getString("Contraseña"));

                lista.add(usuario);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }
          

    // AGREGAR usuario
    public boolean agregarUsuario(Usuario usuario) {
    String sql = "INSERT INTO usuario (Nombre, Apellido, Edad, Cedula, Teléfono, Correo, Id_Especialidad, Id_rol, Contraseña) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
    
    try (Connection conn = conexion.getConnection(); 
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setString(1, usuario.getNombre());
        ps.setString(2, usuario.getApellido());
        ps.setInt(3, usuario.getEdad());
        ps.setString(4, usuario.getCedula());
        ps.setString(5, usuario.getTelefono());
        ps.setString(6, usuario.getCorreo());

        // Manejo de especialidad nula
        if (usuario.getIdEspecialidad() <= 0) {
            ps.setNull(7, java.sql.Types.INTEGER);
        } else {
            ps.setInt(7, usuario.getIdEspecialidad());
        }

        ps.setInt(8, usuario.getIdRol());
        ps.setString(9, encriptarSHA256(usuario.getContrasena()));

        int resultado = ps.executeUpdate();
        return resultado > 0;

    } catch (SQLException e) {
        System.err.println("❌ Error en agregarUsuario: " + e.getMessage());
        e.printStackTrace(); 
        return false;
    }
}

    // MODIFICAR usuario
public boolean modificarUsuario(Usuario usuario) {
    System.out.println("DEBUG: Intentando guardar Cedula: [" + usuario.getCedula() + "] para ID: " + usuario.getIdUsuario());

    boolean actualizaPass = (usuario.getContrasena() != null && !usuario.getContrasena().trim().isEmpty());

    String sql;
    if (actualizaPass) {
        sql = "UPDATE usuario SET Nombre=?, Apellido=?, Teléfono=?, Correo=?, Edad=?, Cedula=?, Id_rol=?, Id_Especialidad=?, Contraseña=? WHERE ID_usuarios=?";
    } else {
        sql = "UPDATE usuario SET Nombre=?, Apellido=?, Teléfono=?, Correo=?, Edad=?, Cedula=?, Id_rol=?, Id_Especialidad=? WHERE ID_usuarios=?";
    }

    try (Connection con = cn.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, usuario.getNombre());
        ps.setString(2, usuario.getApellido());
        ps.setString(3, usuario.getTelefono());
        ps.setString(4, usuario.getCorreo());
        ps.setInt(5, usuario.getEdad());
        ps.setString(6, usuario.getCedula()); 
        if (usuario.getCedula() == null || usuario.getCedula().trim().isEmpty()) {
            Usuario usuarioExistente = obtenerUsuarioPorId(usuario.getIdUsuario());
            ps.setString(6, usuarioExistente.getCedula());
        } else {
            ps.setString(6, usuario.getCedula());
        }
        ps.setInt(7, usuario.getIdRol());

        if (usuario.getIdEspecialidad() <= 0) {
            ps.setNull(8, java.sql.Types.INTEGER);
        } else {
            ps.setInt(8, usuario.getIdEspecialidad());
        }

        if (actualizaPass) {
            ps.setString(9, encriptarSHA256(usuario.getContrasena()));
            ps.setInt(10, usuario.getIdUsuario());
        } else {
            ps.setInt(9, usuario.getIdUsuario());
        }

        int filasAfectadas = ps.executeUpdate();
        System.out.println("DEBUG: Filas actualizadas: " + filasAfectadas);
        return filasAfectadas > 0;
        
    } catch (SQLException e) {
        System.err.println("❌ ERROR SQL EN DAO: " + e.getMessage());
        e.printStackTrace();
        return false;
    }
}

    public boolean eliminarUsuario(int idUsuario) {
        String sql = "DELETE FROM usuario WHERE ID_usuarios = ?";
        try {
            Connection conn = conexion.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idUsuario);
            int resultado = ps.executeUpdate();
            ps.close();
            conn.close();
            return resultado > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Usuario obtenerUsuarioPorId(int idUsuario) {
        Usuario usuario = null;
        String sql = "SELECT * FROM usuario WHERE ID_usuarios = ?";
        try {
            Connection conn = conexion.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idUsuario);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                usuario = new Usuario();
                usuario.setIdUsuario(rs.getInt("ID_usuarios"));
                usuario.setNombre(rs.getString("Nombre"));
                usuario.setApellido(rs.getString("Apellido"));
                usuario.setCedula(rs.getString("Cedula"));
                usuario.setTelefono(rs.getString("Teléfono"));
                usuario.setCorreo(rs.getString("Correo"));
                usuario.setEdad(rs.getInt("Edad"));
                usuario.setIdEspecialidad(rs.getInt("Id_Especialidad"));
                usuario.setIdRol(rs.getInt("Id_rol"));
            }
            rs.close();
            ps.close();
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return usuario;
    }

    // LISTAR roles
public List<Rol> listarRoles() {
    List<Rol> lista = new ArrayList<>();
    String sql = "SELECT * FROM roles";
    try {
        System.out.println(" Intentando obtener conexión...");
        Connection conn = conexion.getConnection();
        
        if (conn == null) {
            System.err.println("❌ ERROR: getConnection() devolvió NULL");
            return lista;
        }
        
        System.out.println(" Conexión obtenida correctamente");
        Statement st = conn.createStatement();
        ResultSet rs = st.executeQuery(sql);
        
        while (rs.next()) {
            Rol rol = new Rol();
            rol.setIdRol(rs.getInt("Id_rol"));
            rol.setNombreRol(rs.getString("Nombre_rol"));
            lista.add(rol);
        }
        rs.close();
        st.close();
        conn.close();
    } catch (SQLException e) {
        System.err.println("❌ ERROR SQL: " + e.getMessage());
        e.printStackTrace();
    }
    return lista;
    }

    // OBTENER nombre de rol por ID
    public String obtenerNombreRol(int idRol) {
        String nombre = "";
        String sql = "SELECT Nombre_rol FROM roles WHERE Id_rol = ?";
        try {
            Connection conn = conexion.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idRol);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                nombre = rs.getString("Nombre_rol");
            }
            rs.close();
            ps.close();
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return nombre;
    }

    // OBTENER ID de rol por nombre
    public int obtenerIdRol(String nombreRol) {
        int id = -1;
        String sql = "SELECT Id_rol FROM roles WHERE Nombre_rol = ?";
        try {
            Connection conn = conexion.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, nombreRol);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                id = rs.getInt("Id_rol");
            }
            rs.close();
            ps.close();
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return id;
    }

    // METODO PARA VALIDAR LOGIN (AHORA DENTRO DE LA CLASE)
    public Usuario validarLogin(String nombre, String passwordEncriptada, String cedula) {
        Usuario usuario = null;
        String sql = "SELECT u.*, r.Nombre_rol FROM usuario u "
                + "INNER JOIN roles r ON u.Id_rol = r.Id_rol "
                + "WHERE u.Nombre = ? AND u.Contraseña = ? AND u.Cedula = ?";

        try {
            Connection conn = conexion.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, nombre);
            ps.setString(2, passwordEncriptada);
            ps.setString(3, cedula);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                usuario = new Usuario();
                usuario.setIdUsuario(rs.getInt("ID_usuarios"));
                usuario.setNombre(rs.getString("Nombre"));
                usuario.setApellido(rs.getString("Apellido"));
                usuario.setCorreo(rs.getString("Correo"));
                usuario.setCedula(rs.getString("Cedula"));
                usuario.setTelefono(rs.getString("Teléfono"));
                usuario.setEdad(rs.getInt("Edad"));
                usuario.setIdRol(rs.getInt("Id_rol"));
            }

            rs.close();
            ps.close();
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return usuario;
    }


public Usuario obtenerUsuarioPorCedula(String cedula) {
    Usuario usuario = null;
    String sql = "SELECT * FROM usuario WHERE Cedula = ?";
    try (Connection conn = conexion.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setString(1, cedula);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                usuario = new Usuario();
                usuario.setIdUsuario(rs.getInt("ID_usuarios"));
                usuario.setNombre(rs.getString("Nombre"));
                usuario.setApellido(rs.getString("Apellido"));
                usuario.setCedula(rs.getString("Cedula"));
                usuario.setTelefono(rs.getString("Teléfono"));
                usuario.setCorreo(rs.getString("Correo"));
                usuario.setEdad(rs.getInt("Edad"));
                usuario.setIdEspecialidad(rs.getInt("Id_Especialidad"));
                usuario.setIdRol(rs.getInt("Id_rol"));
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return usuario;
 }

}