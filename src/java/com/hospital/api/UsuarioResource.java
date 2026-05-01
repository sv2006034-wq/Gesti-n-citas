
package com.hospital.api;

import com.hospital.dao.UsuarioDAO;
import com.hospital.modelo.Usuario;

import javax.ws.rs.*;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


@Path("/usuarios")
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class UsuarioResource {
    
    private UsuarioDAO usuarioDAO = new UsuarioDAO();
    
    //Metodo GET que lista los usuarios
    @GET
    public Response listarUsuarios() {
        try {
            List<Usuario> usuarios = usuarioDAO.listarUsuarios();
            for (Usuario u : usuarios) {
            u.setContrasena(null);
        }
            Map<String, Object> respuesta = new HashMap<>();
            respuesta.put("success", true);
            respuesta.put("message", "Usuarios obtenidos correctamente");
            respuesta.put("total", usuarios.size());
            respuesta.put("data", usuarios);
            
            return Response.ok(respuesta).build();
            
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error al obtener usuarios: " + e.getMessage()
            );
        }
    }
    
    //Metodo GET que obtiene el ID
    @GET
    @Path("/{id}")
    public Response obtenerUsuario(@PathParam("id") int id) {
        System.out.println(">>> API: Consultando usuario con ID: " + id);
        try {
            Usuario usuario = usuarioDAO.obtenerUsuarioPorId(id);
            
            if (usuario != null) {
                usuario.setContrasena(null); 

                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("message", "Usuario encontrado");
                respuesta.put("data", usuario);
                
                return Response.ok(respuesta).build();
            } else {
                return crearRespuestaError(
                    Response.Status.NOT_FOUND,
                    "Usuario no encontrado con ID: " + id
                );
            }
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error al obtener usuario: " + e.getMessage()
            );
        }
    }
    
    //Metodo POST que crea un nuevo usuario
    @POST
    public Response crearUsuario(Usuario usuario) {
        try {
            // Validar datos
            if (!validarUsuario(usuario)) {
                return crearRespuestaError(
                    Response.Status.BAD_REQUEST,
                    "Datos del usuario incompletos o inválidos"
                );
            }
            
            // Crear usuario
            boolean resultado = usuarioDAO.agregarUsuario(usuario);
            
            if (resultado) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("message", "Usuario creado exitosamente");
                respuesta.put("data", usuario);
                
                return Response
                    .status(Response.Status.CREATED)
                    .entity(respuesta)
                    .build();
            } else {
                return crearRespuestaError(
                    Response.Status.INTERNAL_SERVER_ERROR,
                    "Error al crear el usuario"
                );
            }
            
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error al procesar la petición: " + e.getMessage()
            );
        }
    }
    

    @PUT
    @Path("/{id}")
    public Response actualizarUsuario(
            @PathParam("id") int id, 
            Usuario usuario) {
        try {
            // Validar que el usuario existe
            Usuario usuarioExistente = usuarioDAO.obtenerUsuarioPorId(id);
            if (usuarioExistente == null) {
                return crearRespuestaError(
                    Response.Status.NOT_FOUND,
                    "Usuario no encontrado con ID: " + id
                );
            }
            
            // Validar datos
            if (!validarUsuario(usuario)) {
                return crearRespuestaError(
                    Response.Status.BAD_REQUEST,
                    "Datos del usuario incompletos o inválidos"
                );
            }
            
            // Establecer ID y actualizar
            usuario.setIdUsuario(id);
            boolean resultado = usuarioDAO.modificarUsuario(usuario);
            
            if (resultado) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("message", "Usuario actualizado exitosamente");
                respuesta.put("data", usuario);
                
                return Response.ok(respuesta).build();
            } else {
                return crearRespuestaError(
                    Response.Status.INTERNAL_SERVER_ERROR,
                    "Error al actualizar el usuario"
                );
            }
            
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error al procesar la petición: " + e.getMessage()
            );
        }
    }
    
    //Metodo DELETE que elimina el usuario
    @DELETE
    @Path("/{id}")
    public Response eliminarUsuario(@PathParam("id") int id) {
        try {
            // Validar que el usuario existe
            Usuario usuarioExistente = usuarioDAO.obtenerUsuarioPorId(id);
            if (usuarioExistente == null) {
                return crearRespuestaError(
                    Response.Status.NOT_FOUND,
                    "Usuario no encontrado con ID: " + id
                );
            }
            
            // Eliminar usuario
            boolean resultado = usuarioDAO.eliminarUsuario(id);
            
            if (resultado) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("message", "Usuario eliminado exitosamente");
                respuesta.put("id", id);
                
                return Response.ok(respuesta).build();
            } else {
                return crearRespuestaError(
                    Response.Status.INTERNAL_SERVER_ERROR,
                    "Error al eliminar el usuario"
                );
            }
            
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error al procesar la petición: " + e.getMessage()
            );
        }
    }
    
   
    
    //valida que los datos sean correctos
    private boolean validarUsuario(Usuario usuario) {
        return usuario != null &&
               usuario.getNombre() != null && !usuario.getNombre().trim().isEmpty() &&
               usuario.getApellido() != null && !usuario.getApellido().trim().isEmpty() &&
               usuario.getCedula() != null && !usuario.getCedula().trim().isEmpty() &&
               usuario.getCorreo() != null && !usuario.getCorreo().trim().isEmpty() &&
               usuario.getEdad() > 0 &&
               usuario.getIdRol() > 0;
    }
    
    //crea una respuesta si hay un error
    private Response crearRespuestaError(Response.Status status, String mensaje) {
        Map<String, Object> error = new HashMap<>();
        error.put("success", false);
        error.put("error", mensaje);
        error.put("timestamp", System.currentTimeMillis());
        
        return Response.status(status).entity(error).build();
    }

    // Nuevo endpoint para buscar por Cédula
    @GET
    @Path("/buscar/{cedula}")
    public Response buscarPorCedula(@PathParam("cedula") String cedula) {
        try {
            Usuario usuario = usuarioDAO.obtenerUsuarioPorCedula(cedula);

            if (usuario != null) {
                usuario.setContrasena(null); // Seguridad

                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("message", "Usuario encontrado");
                respuesta.put("data", usuario);

                return Response.ok(respuesta).build();
            } else {
                return crearRespuestaError(
                    Response.Status.NOT_FOUND,
                    "No existe un usuario con la cédula: " + cedula
                );
            }
        } catch (Exception e) {
            return crearRespuestaError(
                Response.Status.INTERNAL_SERVER_ERROR,
                "Error en la búsqueda: " + e.getMessage()
            );
        }
    }
}    