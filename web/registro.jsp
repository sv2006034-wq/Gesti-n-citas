<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="/GestionUsuariosWeb/interfazes/favicon.png.png?v=2">
    <title>Registro - Sistema Hospital</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;700&display=swap" rel="stylesheet">
    <style>
    
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 40px 20px;
    }

    .forms-register {
        width: 100%;
        max-width: 600px; 
        background: white;
        padding: 40px;
        border-radius: 20px;
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
    }

    .forms-register h4 {
        grid-column: span 2;
        text-align: center;
        color: #1e3c72;
        margin-bottom: 30px;
        font-size: 26px;
        font-weight: 600;
        position: relative;
    }

    .forms-register h4::after {
        content: '';
        display: block;
        width: 50px;
        height: 4px;
        background: #1e3c72;
        margin: 10px auto;
        border-radius: 2px;
    }

    .form-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 15px;
    }


    .controls {
        width: 100%;
        padding: 12px 15px;
        border: 2px solid #eee; 
        border-radius: 10px;
        font-size: 15px;
        transition: all 0.3s ease;
        outline: none;
    }

    .controls:focus {
        border-color: #1e3c72;
        box-shadow: 0 0 8px rgba(30, 60, 114, 0.1);
        background-color: #f8f9fa;
    }

    .solo-registro-externo {
        grid-column: span 2;
        text-align: center; 
        margin-top: 15px;
    }
    .botons {
        grid-column: span 2;
        background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
        color: white;
        padding: 15px;
        border: none;
        border-radius: 12px;
        font-weight: bold;
        font-size: 16px;
        cursor: pointer;
        margin-top: 20px;
        transition: transform 0.3s, box-shadow 0.3s;
    }

    .botons:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(30, 60, 114, 0.4);
    }

    .error-message, .success-message {
        grid-column: span 2;
        padding: 12px;
        border-radius: 8px;
        text-align: center;
        font-size: 14px;
        margin-bottom: 15px;
        display: none;
    }

    .error-message { background: #fee2e2; color: #dc2626; border: 1px solid #fecaca; }
    .success-message { background: #dcfce7; color: #166534; border: 1px solid #bbf7d0; }

    @media (max-width: 500px) {
        .form-grid {
            grid-template-columns: 1fr;
        }
        .botons {
            grid-column: span 1;
        }
    }
</style>
</head>
<body>
    <body>
    <div class="register-background">
        <section class="forms-register">
            <h4 id="modalTitulo">Formulario Registro</h4>
          
            <div id="errorMessage" class="error-message"></div>
            <div id="successMessage" class="success-message"></div>

            <form id="formRegistro">
    <div class="form-grid"> <input type="hidden" name="idUsuario" id="idUsuario" value="0">
        
        <input class="controls" type="text" id="nombre" placeholder="Nombre" required />
        <input class="controls" type="text" id="apellido" placeholder="Apellido" required />
        <input class="controls" type="number" id="edad" placeholder="Edad" required />
        <input class="controls" type="email" id="correo" placeholder="Correo" required />
        
        <div id="contenedorPassword">
            <input class="controls" type="password" id="contrasena" placeholder="Contraseña" required />
            <input class="controls" type="password" id="confirmarContrasena" placeholder="Confirmar contraseña" required />
        </div>
        
        <input class="controls" type="text" id="cedula" placeholder="Cédula" required />
        <input class="controls" type="text" id="telefono" placeholder="Teléfono" required />

        <div id="contenedorRol" style="display: none;">
            <label style="color: #333; font-size: 14px; margin-bottom: 5px; display: block; font-weight: 600;">Asignar Rol:</label>
            <select id="idRol" class="controls">
                <option value="1">Paciente</option>
                <option value="2">Médico</option>
                <option value="3">Administrador</option>
            </select>
        </div>

        <div id="seccionExtra" class="solo-registro-externo">
            <p style="text-align: center; margin: 10px 0; font-size: 14px;">
                <input type="checkbox" id="terminosCheck"> Estoy de acuerdo con los <a href="#" style="color: #1e3c72;">Términos y condiciones</a>
            </p>
            <p style="text-align: center; font-size: 14px;">
                <a href="login.jsp" style="color: #1e3c72; text-decoration: none; font-weight: 600;">¿Ya tengo cuenta?</a>
            </p>
        </div>

        <button class="botons" type="submit">Guardar Usuario</button>
    </div> 
 </form>
</section>
    </div>

    <script>
        document.getElementById('formRegistro').addEventListener('submit', async (e) => {
            e.preventDefault();

            const errorDiv = document.getElementById('errorMessage');
            const successDiv = document.getElementById('successMessage');
            errorDiv.style.display = 'none';
            successDiv.style.display = 'none';

            const elIdUsuario = document.getElementById('idUsuario');
            const elContrasena = document.getElementById('contrasena');
            const elConfirmar = document.getElementById('confirmarContrasena');
            const idUsuario = elIdUsuario ? (parseInt(elIdUsuario.value) || 0) : 0;
            const contrasena = elContrasena ? elContrasena.value.trim() : '';
            const confirmarContrasena = elConfirmar ? elConfirmar.value.trim() : '';

            if (contrasena !== "" && contrasena !== confirmarContrasena) {
                errorDiv.textContent = 'Las contraseñas no coinciden';
                errorDiv.style.display = 'block';
                return;
            }

            const usuario = {
                idUsuario: idUsuario,
                nombre: document.getElementById('nombre')?.value || '',
                apellido: document.getElementById('apellido')?.value || '',
                edad: parseInt(document.getElementById('edad')?.value) || 0,
                correo: document.getElementById('correo')?.value || '',
                cedula: document.getElementById('cedula')?.value || '',
                telefono: document.getElementById('telefono')?.value || '',
                idRol: parseInt(document.getElementById('idRol')?.value) || 1,
                idEspecialidad: parseInt(document.getElementById('idEspecialidad')?.value) || 0
            };

            if (idUsuario === 0) {
                if (contrasena === "") {
                    errorDiv.textContent = 'La contraseña es obligatoria para nuevos';
                    errorDiv.style.display = 'block';
                    return;
                }
                usuario.contrasena = contrasena;
            } else if (contrasena !== "") {
                usuario.contrasena = contrasena;
            }
            try {
                const idFinal = parseInt(usuario.idUsuario) || 0; 
                console.log("🔍 Valor de idFinal detectado:", idFinal);

                let url = "/GestionUsuariosWeb/api/auth/registro";
                let method = "POST";

                if (idFinal > 0) {
                    url = "/GestionUsuariosWeb/api/usuarios/" + idFinal;
                    method = "PUT";
                }

                console.log("URL FINAL ENVIADA:", url);
                console.log("🛠️ MÉTODO:", method);

                const response = await fetch(url, {
                    method: method,
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(usuario)
                });

                const result = await response.json();

                if (result.success || response.ok) { 
                    successDiv.textContent = result.message || '¡Operación exitosa!';
                    successDiv.style.display = 'block';
                    document.getElementById('formRegistro').reset();

                    setTimeout(() => {
                        if (window.parent && window.parent.guardadoExitoso) {
                            window.parent.guardadoExitoso(); 
                        } else if (window.parent && window.parent.cerrarModal) {
                            window.parent.cerrarModal();
                        } else {
                            window.location.href = 'login.jsp';
                        }
                    }, 1500);
                } else {
                    errorDiv.textContent = result.error || 'Error en el servidor';
                    errorDiv.style.display = 'block';
                }
            } catch (error) {
                errorDiv.textContent = 'Error de conexión con la API';
                errorDiv.style.display = 'block';
                console.error(error);
            }
        });

       
        document.addEventListener('DOMContentLoaded', () => {
            const esRegistroExterno = (window.self === window.top);
            const seccionExtra = document.getElementById('seccionExtra');
            const titulo = document.getElementById('modalTitulo');

            if (esRegistroExterno) {
                
                seccionExtra.style.display = 'block';
                titulo.textContent = "Crear Cuenta Nueva";
            } else {
                
                seccionExtra.style.display = 'none';
                titulo.textContent = "Gestionar Usuario";
            }
        });
    </script>
</body>
</html>