package com.hospital.modelo;

public class Cita {
    private int idCita;
    private String fecha;
    private String hora;
    private String motivo;
    private int idUsuarios;
    private int idNotificacion;
    private String nombre;
    private String apellido;
    private int edad;
    private String telefono;
    private String email;
    private String tipoDocumento;
    private String numeroDocumento;
    private String estado;

    public Cita() {
    }
    
    public Cita(int idCita, String fecha, String hora, String motivo, 
                int idUsuarios, int idNotificacion, String nombre, String apellido, int edad, 
                String telefono, String email) {
        this.idCita = idCita;
        this.fecha = fecha;
        this.hora = hora;
        this.motivo = motivo;
        this.idUsuarios = idUsuarios;
        this.idNotificacion = idNotificacion;
        this.nombre = nombre;
        this.apellido = apellido;
        this.edad = edad;
        this.telefono = telefono;
        this.email = email;
    }
    
    public Cita(String fecha, String hora, String motivo, 
                int idUsuarios, int idNotificacion, String nombre, String apellido, int edad, 
                String telefono, String email) {
        this.fecha = fecha;
        this.hora = hora;
        this.motivo = motivo;
        this.idUsuarios = idUsuarios;
        this.idNotificacion = idNotificacion;
        this.nombre = nombre;
        this.apellido = apellido;
        this.edad = edad;
        this.telefono = telefono;
        this.email = email;
    }
    
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getApellido() { return apellido; }
    public void setApellido(String apellido) { this.apellido = apellido; }

    public int getEdad() { return edad; }
    public void setEdad(int edad) { this.edad = edad; }

    public String getTelefono() { return telefono; }
    public void setTelefono(String telefono) { this.telefono = telefono; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public int getIdCita() { return idCita; }
    public void setIdCita(int idCita) { this.idCita = idCita; }
    
    public String getFecha() { return fecha; }
    public void setFecha(String fecha) { this.fecha = fecha; }
    
    public String getHora() { return hora; }
    public void setHora(String hora) { this.hora = hora; }
    
    public String getMotivo() { return motivo; }
    public void setMotivo(String motivo) { this.motivo = motivo; }
    
    public int getIdUsuarios() { return idUsuarios; }
    public void setIdUsuarios(int idUsuarios) { this.idUsuarios = idUsuarios; }
    
    public int getIdNotificacion() { return idNotificacion; }
    public void setIdNotificacion(int idNotificacion) { this.idNotificacion = idNotificacion; }
    
    public String getTipoDocumento() { return tipoDocumento; }
    public void setTipoDocumento(String tipoDocumento) { this.tipoDocumento = tipoDocumento; }

    public String getNumeroDocumento() { return numeroDocumento; }
    public void setNumeroDocumento(String numeroDocumento) { this.numeroDocumento = numeroDocumento; }
    
    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
    
    @Override
    public String toString() {
        return "Cita{" +
                "idCita=" + idCita +
                ", idUsuarios=" + idUsuarios +
                ", idNotificacion=" + idNotificacion +
                ", nombre='" + nombre + '\'' +
                ", apellido='" + apellido + '\'' +
                ", documento='" + tipoDocumento + " " + numeroDocumento + '\'' +
                ", email='" + email + '\'' +
                ", telefono='" + telefono + '\'' +
                ", edad=" + edad +
                ", fecha='" + fecha + '\'' +
                ", hora='" + hora + '\'' +
                ", motivo='" + motivo + '\'' +
                '}';
    }
}
