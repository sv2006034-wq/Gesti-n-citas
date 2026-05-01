package com.hospital.api;

import com.hospital.dao.ReporteDAO;
import com.hospital.modelo.Reporte;

import javax.ws.rs.*;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Path("/reportes")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class ReporteResource {
    
    private ReporteDAO reporteDAO = new ReporteDAO();
    
    /**
     * GET /api/reportes
     * Listar todos los reportes
     */
    @GET
    public Response listarReportes() {
        try {
            List<Reporte> reportes = reporteDAO.listarReportes();
            
            Map<String, Object> respuesta = new HashMap<>();
            respuesta.put("success", true);
            respuesta.put("message", "Reportes obtenidos correctamente");
            respuesta.put("total", reportes.size());
            respuesta.put("data", reportes);
            
            return Response.ok(respuesta).build();
            
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error al obtener reportes: " + e.getMessage()
            );
        }
    }
    
    /**
     * GET /api/reportes/cita/{idCita}
     * Obtener reporte por ID de cita
     */
    @GET
    @Path("/{id}")
    public Response obtenerReporte(@PathParam("id") int id) {
        try {
            Reporte reporte = reporteDAO.obtenerReportePorId(id);
            
            if (reporte != null) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("message", "Reporte encontrado");
                respuesta.put("data", reporte);
                
                return Response.ok(respuesta).build();
            } else {
                return crearRespuestaError(
                    Response.Status.NOT_FOUND,
                    "Reporte no encontrado con ID: " + id
                );
            }
            
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error al obtener reporte: " + e.getMessage()
            );
        }
    }
    
    /**
     * GET /api/reportes/cita/{idCita}
     * Obtener reporte buscando por el ID de la cita
     */
    @GET
    @Path("/cita/{idCita}")
    public Response obtenerReportePorCita(@PathParam("idCita") int idCita) {
        try {
            Reporte reporte = reporteDAO.obtenerReportePorCita(idCita);
            
            if (reporte != null) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("message", "Reporte encontrado para la cita");
                respuesta.put("data", reporte);
                return Response.ok(respuesta).build();
            } else {
                return crearRespuestaError(
                    Response.Status.NOT_FOUND,
                    "No se encontró un reporte asociado a la cita: " + idCita
                );
            }
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error al buscar reporte por cita: " + e.getMessage()
            );
        }
    }
    /**
     * POST /api/reportes
     * Crear nuevo reporte
     */
   @POST
public Response crearReporte(Reporte reporte) {
    try {
        if (reporte.getDiagnostico() == null || reporte.getDiagnostico().trim().isEmpty() ||
            reporte.getTratamiento() == null || reporte.getTratamiento().trim().isEmpty()) {
            return crearRespuestaError(Response.Status.BAD_REQUEST, "Diagnóstico y tratamiento son obligatorios.");
        }

        if (reporteDAO.obtenerReportePorCita(reporte.getIdCita()) != null) {
            return crearRespuestaError(Response.Status.CONFLICT, "Ya existe un reporte para esta cita.");
        }

        boolean creado = reporteDAO.crearReporte(reporte);
        
        if (creado) {
            Map<String, Object> exito = new HashMap<>();
            exito.put("success", true);
            exito.put("message", "Reporte creado con éxito");
            return Response.ok(exito).build();
        } else {
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "Error al insertar en la base de datos.");
        }
    } catch (Exception e) {
        e.printStackTrace(); 
        return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "Error interno: " + e.getMessage());
    }
}
    
    /**
     * PUT /api/reportes/{id}
     * Actualizar reporte existente
     */
    @PUT
    @Path("/{id}")
    public Response actualizarReporte(@PathParam("id") int id, Reporte reporte) {
        try {
            Reporte reporteExistente = reporteDAO.obtenerReportePorId(id);
            if (reporteExistente == null) {
                return crearRespuestaError(
                    Response.Status.NOT_FOUND,
                    "Reporte no encontrado con ID: " + id
                );
            }
            
            if (!validarReporte(reporte)) {
                return crearRespuestaError(
                    Response.Status.BAD_REQUEST,
                    "Datos del reporte incompletos o inválidos"
                );
            }
            
            reporte.setIdReporte(id);
            
            boolean resultado = reporteDAO.actualizarReporte(reporte);
            
            if (resultado) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("message", "Reporte actualizado exitosamente");
                respuesta.put("data", reporte);
                
                return Response.ok(respuesta).build();
                
            } else {
                return crearRespuestaError(
                    Response.Status.INTERNAL_SERVER_ERROR,
                    "Error al actualizar el reporte"
                );
            }
            
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error al procesar el reporte: " + e.getMessage()
            );
        }
    }
    
    /**
     * Validar datos del reporte
     */
    private boolean validarReporte(Reporte reporte) {
        return reporte != null &&
               reporte.getIdCita() > 0 &&
               reporte.getDiagnostico() != null && !reporte.getDiagnostico().trim().isEmpty();
    }
    
    /**
     * Crear respuesta de error estándar
     */
    private Response crearRespuestaError(Response.Status status, String mensaje) {
        Map<String, Object> error = new HashMap<>();
        error.put("success", false);
        error.put("error", mensaje);
        error.put("timestamp", System.currentTimeMillis());
        
        return Response.status(status).entity(error).build();
    }
}