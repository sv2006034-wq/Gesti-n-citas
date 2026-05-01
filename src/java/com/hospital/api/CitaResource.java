package com.hospital.api;

import com.hospital.dao.CitaDAO;
import com.hospital.modelo.Cita;
import javax.ws.rs.*;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Path("/citas")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class CitaResource {
    
    private CitaDAO citaDAO = new CitaDAO();
    
    @GET
    public Response listarCitas() {
        try {
            List<Cita> citas = citaDAO.listarCitas();
            Map<String, Object> respuesta = new HashMap<>();
            respuesta.put("success", true);
            respuesta.put("message", "Citas obtenidas correctamente");
            respuesta.put("total", citas.size());
            respuesta.put("data", citas);
            return Response.ok(respuesta).build();
        } catch (Exception e) {
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "Error: " + e.getMessage());
        }
    }
    
    @GET
    @Path("/{id}")
    public Response obtenerCita(@PathParam("id") int id) {
        try {
            Cita cita = citaDAO.obtenerCitaPorId(id);
            if (cita != null) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("data", cita);
                return Response.ok(respuesta).build();
            }
            return crearRespuestaError(Response.Status.NOT_FOUND, "Cita no encontrada");
        } catch (Exception e) {
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "Error: " + e.getMessage());
        }
    }

    @GET
    @Path("/usuario/{idUsuario}")
    public Response obtenerCitasPorUsuario(@PathParam("idUsuario") int idUsuario) {
        try {
            List<Cita> citas = citaDAO.obtenerCitasPorUsuario(idUsuario);
            Map<String, Object> respuesta = new HashMap<>();
            respuesta.put("success", true);
            respuesta.put("data", citas);
            return Response.ok(respuesta).build();
        } catch (Exception e) {
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "Error: " + e.getMessage());
        }
    }

    @POST
    public Response crearCita(Cita cita) {
        try {
            if (!validarDatosCita(cita)) {
                return crearRespuestaError(Response.Status.BAD_REQUEST, "Datos incompletos");
            }
            boolean resultado = citaDAO.agregarCita(cita);
            if (resultado) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                return Response.status(Response.Status.CREATED).entity(respuesta).build();
            }
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "No se pudo crear");
        } catch (Exception e) {
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "Error: " + e.getMessage());
        }
    }

    @PUT
    @Path("/{id}")
    public Response modificarCita(@PathParam("id") int id, Cita cita) {
        try {
            cita.setIdCita(id);
            boolean resultado = citaDAO.modificarCita(cita);
            if (resultado) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                return Response.ok(respuesta).build();
            }
            return crearRespuestaError(Response.Status.NOT_FOUND, "No se pudo modificar");
        } catch (Exception e) {
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "Error: " + e.getMessage());
        }
    }

    @DELETE
    @Path("/{id}")
    public Response eliminarCita(@PathParam("id") int id) {
        boolean ok = citaDAO.cancelarCita(id);
        if (ok) {
            Map<String, Object> respuesta = new HashMap<>();
            respuesta.put("success", true);
            return Response.ok(respuesta).build();
        }
        return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "No se pudo cancelar");
    }

    @GET
    @Path("/buscar/{numeroDocumento}")
    public Response buscarCitasPorDocumento(@PathParam("numeroDocumento") String documento) {
        try {
            List<Cita> citas = citaDAO.buscarCitasPorDocumento(documento);
            Map<String, Object> respuesta = new HashMap<>();
            respuesta.put("success", true);
            respuesta.put("data", citas);
            return Response.ok(respuesta).build();
        } catch (Exception e) {
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "Error: " + e.getMessage());
        }
    }

    @PUT
    @Path("/{id}/atender")
    public Response atenderCita(@PathParam("id") int id) {
        try {
            boolean ok = citaDAO.actualizarEstadoAtendido(id);
            if (ok) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("message", "Atendida correctamente");
                return Response.ok(respuesta).build();
            }
            return crearRespuestaError(Response.Status.NOT_FOUND, "No se pudo actualizar");
        } catch (Exception e) {
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "Error: " + e.getMessage());
        }
    }

    private boolean validarDatosCita(Cita cita) {
        return cita != null && cita.getFecha() != null && cita.getMotivo() != null;
    }

    private Response crearRespuestaError(Response.Status status, String mensaje) {
        Map<String, Object> error = new HashMap<>();
        error.put("success", false);
        error.put("error", mensaje);
        return Response.status(status).entity(error).build();
    }
}