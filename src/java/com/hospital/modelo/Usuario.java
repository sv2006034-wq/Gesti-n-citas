
package com.hospital.modelo;

public class Usuario {
    private int idUsuario;
    private String nombre;
    private String apellido;
    private String cedula;
    private String telefono;
    private String correo;
    private int edad;
    private int idEspecialidad;
    private int idRol;
    private String contrasena;
    
    // constructor vacio
    public Usuario() {
    }
    
    // Constructor completo
    public Usuario(int idUsuario, String nombre, String apellido, String cedula, 
                   String telefono, String correo, int edad, int idEspecialidad, 
                   int idRol, String contrasena) {
        this.idUsuario = idUsuario;
        this.nombre = nombre;
        this.apellido = apellido;
        this.cedula = cedula;
        this.telefono = telefono;
        this.correo = correo;
        this.edad = edad;
        this.idEspecialidad = idEspecialidad;
        this.idRol = idRol;
        this.contrasena = contrasena;
    }
    
    // constructor sin id
    public Usuario(String nombre, String apellido, String cedula, String telefono, 
                   String correo, int edad, int idEspecialidad, int idRol, String contrasena) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.cedula = cedula;
        this.telefono = telefono;
        this.correo = correo;
        this.edad = edad;
        this.idEspecialidad = idEspecialidad;
        this.idRol = idRol;
        this.contrasena = contrasena;
    }

    // Getters y Setters
    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getApellido() {
        return apellido;
    }

    public void setApellido(String apellido) {
        this.apellido = apellido;
    }

    public String getCedula() {
        return cedula;
    }

    public void setCedula(String cedula) {
        this.cedula = cedula;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public int getEdad() {
        return edad;
    }

    public void setEdad(int edad) {
        this.edad = edad;
    }

    public int getIdEspecialidad() {
        return idEspecialidad;
    }

    public void setIdEspecialidad(int idEspecialidad) {
        this.idEspecialidad = idEspecialidad;
    }

    public int getIdRol() {
        return idRol;
    }

    public void setIdRol(int idRol) {
        this.idRol = idRol;
    }

    public String getContrasena() {
        return contrasena;
    }

    public void setContrasena(String contrasena) {
        this.contrasena = contrasena;
    }
}