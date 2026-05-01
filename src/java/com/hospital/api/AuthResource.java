package com.hospital.api;

import com.hospital.dao.UsuarioDAO;
import com.hospital.modelo.Usuario;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import javax.ws.rs.*;
import javax.ws.rs.core.Context;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;

@Path("/auth") 
@Produces(MediaType.APPLICATION_JSON)
@Consumes(MediaType.APPLICATION_JSON)
public class AuthResource {

    private UsuarioDAO usuarioDAO = new UsuarioDAO();
    @Context private HttpServletRequest request;

    // METODOS DE CONSULTA Y ELIMINACIÓN 

    @GET
    @Path("/") 
    public Response listarTodos() {
        Map<String, Object> respuesta = new HashMap<>();
        try {
            List<Usuario> lista = usuarioDAO.listarUsuarios();
            respuesta.put("success", true);
            respuesta.put("data", lista);
            return Response.ok(respuesta).build();
        } catch (Exception e) {
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "Error: " + e.getMessage());
        }
    }

    @POST
    @Path("/eliminar_usuario")
    @Consumes(MediaType.WILDCARD)
    @Produces(MediaType.APPLICATION_JSON)
    public Response eliminar(@QueryParam("id") int id) {
        try {
            boolean eliminado = usuarioDAO.eliminarUsuario(id);
            Map<String, Object> res = new HashMap<>();
            res.put("success", eliminado);
            return Response.ok(res).build();
        } catch (Exception e) {
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, e.getMessage());
        }
    }
    @POST
    @Path("/login")
    public Response login(Map<String, String> credenciales) {
        try {
            String correo = credenciales.get("correo");
            String contrasena = credenciales.get("contrasena");
            
            if (correo == null || contrasena == null) {
                return crearRespuestaError(Response.Status.BAD_REQUEST, "Datos requeridos");
            }
            
            Usuario usuario = buscarUsuarioPorCorreo(correo);
            
            if (usuario != null) {
        if (usuario.getContrasena() == null) {
            System.err.println("ALERTA: El usuario " + correo + " existe pero tiene contraseña NULA en la DB.");
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, 
                   "Error interno: La cuenta no tiene una contraseña configurada.");
        }

        String passInputEncriptada = usuarioDAO.encriptarSHA256(contrasena);
        
        if (usuario.getContrasena().equals(passInputEncriptada)) {
            
            HttpSession session = request.getSession(true);
            session.setAttribute("usuarioLogueado", usuario);

            Map<String, Object> respuesta = new HashMap<>();
            respuesta.put("success", true);
            respuesta.put("message", "¡Bienvenido!");
            
            Map<String, Object> userData = new HashMap<>();
            userData.put("idUsuario", usuario.getIdUsuario()); 
            userData.put("nombre", usuario.getNombre());
            userData.put("apellido", usuario.getApellido()); 
            userData.put("correo", usuario.getCorreo());
            userData.put("idRol", usuario.getIdRol());
            respuesta.put("data", userData);
            
            return Response.ok(respuesta).build();
        }
    }
            return crearRespuestaError(Response.Status.UNAUTHORIZED, "Credenciales incorrectas");
        } catch (Exception e) {
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, e.getMessage());
        }
    }

    @POST
    @Path("/registro")
    public Response registro(Usuario usuario) {
        try {
            if (!validarDatosRegistro(usuario)) {
                return crearRespuestaError(Response.Status.BAD_REQUEST, "Datos incompletos");
            }

            HttpSession session = request.getSession(false);
            Usuario adminLogueado = (session != null) ? (Usuario) session.getAttribute("usuarioLogueado") : null;

           
            if (adminLogueado == null || adminLogueado.getIdRol() != 3) {
                usuario.setIdRol(1);
                usuario.setIdEspecialidad(0);
            }

            boolean resultado;
            String mensajeExito;

            if (usuario.getIdUsuario() == 0) {
                if (buscarUsuarioPorCorreo(usuario.getCorreo()) != null) {
                    return crearRespuestaError(Response.Status.CONFLICT, "El correo ya existe");
                }
                resultado = usuarioDAO.agregarUsuario(usuario);
                mensajeExito = "Usuario registrado correctamente";
            } else {
                resultado = usuarioDAO.modificarUsuario(usuario);
                mensajeExito = "Usuario actualizado correctamente";
            }

            if (resultado) {
                Map<String, Object> respuesta = new HashMap<>();
                respuesta.put("success", true);
                respuesta.put("message", mensajeExito);
                return Response.ok(respuesta).build();
            } else {
                return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, "Error en DB");
            }
        } catch (Exception e) {
            return crearRespuestaError(Response.Status.INTERNAL_SERVER_ERROR, e.getMessage());
        }
    }

    private Usuario buscarUsuarioPorCorreo(String correo) {
        for (Usuario u : usuarioDAO.listarUsuarios()) {
            if (u.getCorreo().equalsIgnoreCase(correo)) return u;
        }
        return null;
    }

    private boolean validarDatosRegistro(Usuario usuario) {
        return usuario != null && usuario.getNombre() != null && !usuario.getNombre().trim().isEmpty() &&
               usuario.getCorreo() != null && usuario.getEdad() > 0;
    }

    private Response crearRespuestaError(Response.Status status, String mensaje) {
        Map<String, Object> error = new HashMap<>();
        error.put("success", false);
        error.put("error", mensaje);
        return Response.status(status).entity(error).build();
    }
}