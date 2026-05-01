package com.hospital.modelo;

import java.sql.Timestamp;

public class Reporte {
    private int idReporte;
    private int idCita;
    private String diagnostico;
    private String tratamiento;
    private String observaciones;
    private Timestamp fechaCreacion;
    
    // Constructor vacío
    public Reporte() {
    }
    
    public Reporte(int idReporte, int idCita, String diagnostico, String tratamiento, 
                   String observaciones, Timestamp fechaCreacion) {
        this.idReporte = idReporte;
        this.idCita = idCita;
        this.diagnostico = diagnostico;
        this.tratamiento = tratamiento;
        this.observaciones = observaciones;
        this.fechaCreacion = fechaCreacion;
    }
    
    // Constructor sin ID (para insertar)
    public Reporte(int idCita, String diagnostico, String tratamiento, String observaciones) {
        this.idCita = idCita;
        this.diagnostico = diagnostico;
        this.tratamiento = tratamiento;
        this.observaciones = observaciones;
    }
    
    // Getters y Setters
    public int getIdReporte() {
        return idReporte;
    }
    
    public void setIdReporte(int idReporte) {
        this.idReporte = idReporte;
    }
    
    public int getIdCita() {
        return idCita;
    }
    
    public void setIdCita(int idCita) {
        this.idCita = idCita;
    }
    
    public String getDiagnostico() {
        return diagnostico;
    }
    
    public void setDiagnostico(String diagnostico) {
        this.diagnostico = diagnostico;
    }
    
    public String getTratamiento() {
        return tratamiento;
    }
    
    public void setTratamiento(String tratamiento) {
        this.tratamiento = tratamiento;
    }
    
    public String getObservaciones() {
        return observaciones;
    }
    
    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }
    
    public Timestamp getFechaCreacion() {
        return fechaCreacion;
    }
    
    public void setFechaCreacion(Timestamp fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }
    
    @Override
    public String toString() {
        return "Reporte{" +
                "idReporte=" + idReporte +
                ", idCita=" + idCita +
                ", diagnostico='" + diagnostico + '\'' +
                ", tratamiento='" + tratamiento + '\'' +
                ", observaciones='" + observaciones + '\'' +
                ", fechaCreacion=" + fechaCreacion +
                '}';
    }
}