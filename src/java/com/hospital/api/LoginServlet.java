package com.hospital.api;

import com.hospital.modelo.Usuario;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet") 
public class LoginServlet extends HttpServlet {
    
   @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response) 
        throws ServletException, IOException {
    
    String idUsuarioStr = request.getParameter("idUsuario");
    String nombre = request.getParameter("nombre");
    String apellido = request.getParameter("apellido");
    String correo = request.getParameter("correo");
    String idRolStr = request.getParameter("idRol");
    String nombreRol = request.getParameter("nombreRol");
    
    if (idUsuarioStr != null && idRolStr != null) {
        int idRol = Integer.parseInt(idRolStr);
        Usuario usuario = new Usuario();
        usuario.setIdUsuario(Integer.parseInt(idUsuarioStr));
        usuario.setNombre(nombre);
        usuario.setApellido(apellido);
        usuario.setCorreo(correo);
        usuario.setIdRol(idRol);
        
        HttpSession session = request.getSession();
        session.setAttribute("usuario", usuario);
        
        String rolValidar = (nombreRol != null) ? nombreRol.toLowerCase() : "";

        if (idRol == 3 || rolValidar.contains("admin")) {
            response.sendRedirect("dashboard-admin.jsp");
        } else if (idRol == 2 || rolValidar.contains("medico")) {
            response.sendRedirect("dashboard-medico.jsp");
        } else {
            response.sendRedirect("dashboard-paciente.jsp");
        }
    } else {
        response.sendRedirect("login.jsp?error=Datos_incompletos");
    }
 }
}