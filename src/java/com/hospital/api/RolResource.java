package com.hospital.api;

import com.hospital.dao.UsuarioDAO;
import com.hospital.modelo.Rol;

import javax.ws.rs.*;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


@Path("/roles")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)

public class RolResource {
    
    private UsuarioDAO usuarioDAO = new UsuarioDAO();
    
    //Metodo GET que lista los usuarios
    @GET
    public Response listarRoles() {
        try {
            List<Rol> roles = usuarioDAO.listarRoles();
            
            Map<String, Object> respuesta = new HashMap<>();
            respuesta.put("success", true);
            respuesta.put("message", "Roles obtenidos correctamente");
            respuesta.put("total", roles.size());
            respuesta.put("data", roles);
            
            return Response.ok(respuesta).build();
            
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error al obtener roles: " + e.getMessage()
            );
        }
    }
    
    //Metodo GET que obtiene el ID por el rol
    @GET
    @Path("/{id}")
    public Response obtenerRol(@PathParam("id") int id) {
        try {
            String nombreRol = usuarioDAO.obtenerNombreRol(id);
            
            if (nombreRol != null && !nombreRol.isEmpty()) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("message", "Rol encontrado");
                respuesta.put("idRol", id);
                respuesta.put("nombreRol", nombreRol);
                
                return Response.ok(respuesta).build();
            } else {
                return crearRespuestaError(
                    Response.Status.NOT_FOUND,
                    "Rol no encontrado con ID: " + id
                );
            }
            
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error al obtener rol: " + e.getMessage()
            );
        }
    }
    
    //metodo GET que obtiene el ID por nombre 
    @GET
    @Path("/nombre/{nombreRol}")
    public Response obtenerIdRol(@PathParam("nombreRol") String nombreRol) {
        try {
            int idRol = usuarioDAO.obtenerIdRol(nombreRol);
            
            if (idRol != -1) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("message", "Rol encontrado");
                respuesta.put("idRol", idRol);
                respuesta.put("nombreRol", nombreRol);
                
                return Response.ok(respuesta).build();
            } else {
                return crearRespuestaError(
                    Response.Status.NOT_FOUND,
                    "Rol no encontrado con nombre: " + nombreRol
                );
            }
            
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error al obtener rol: " + e.getMessage()
            );
        }
    }
    
    // crear respuesta de error instantaneo
    private Response crearRespuestaError(Response.Status status, String mensaje) {
        Map<String, Object> error = new HashMap<>();
        error.put("success", false);
        error.put("error", mensaje);
        error.put("timestamp", System.currentTimeMillis());
        
        return Response.status(status).entity(error).build();
    }
}