<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    com.hospital.modelo.Usuario userObj = (com.hospital.modelo.Usuario) session.getAttribute("usuario");

    if (userObj == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if (userObj.getIdRol() != 3) {
        response.sendRedirect("login.jsp?error=No_tienes_permisos");
        return;
    }

    String nombreCompleto = userObj.getNombre() + " " + userObj.getApellido();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="/GestionUsuariosWeb/interfazes/favicon.png.png?v=2">
    <title>Panel de Administrador</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;700&display=swap" rel="stylesheet">
    <style>
       
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { 
            font-family: "Montserrat", sans-serif; 
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); 
            min-height: 100vh; 
            padding: 20px; 
        }
        .container { max-width: 1400px; margin: 0 auto; }

        
        .header { background: rgba(255, 255, 255, 0.95); border-radius: 15px; padding: 25px 35px; margin-bottom: 30px; box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3); display: flex; justify-content: space-between; align-items: center; }
        .header h1 { color: #1e90ff; font-size: 28px; }
        .user-info { display: flex; align-items: center; gap: 15px; }
        .logout-btn { background: #ff6b6b; color: white; padding: 10px 20px; border-radius: 20px; text-decoration: none; font-weight: bold; border: none; cursor: pointer; transition: 0.3s; }
        .logout-btn:hover { background: #ee5a6f; transform: translateY(-2px); }

        
        .stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-bottom: 30px; }
        .stat-box { background: white; border-radius: 15px; padding: 25px; text-align: center; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .stat-box h4 { color: #1e90ff; margin-bottom: 10px; }
        .stat-box .number { color: #667eea; font-size: 36px; font-weight: bold; }

      
        .content-section { background: white; border-radius: 15px; padding: 30px; box-shadow: 0 10px 40px rgba(0,0,0,0.2); }
        .section-header { 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            flex-wrap: wrap;
            margin-bottom: 25px; 
        }
        .search-container {
            display: flex;
            gap: 5px;
            align-items: center;
        }
        .btn-primary { background: #667eea; color: white; padding: 12px 30px; border-radius: 25px; border: none; cursor: pointer; font-weight: bold; }
        table { width: 100%; border-collapse: collapse; }
        table th { background: #667eea; color: white; padding: 15px; text-align: left; }
        table td { padding: 15px; border-bottom: 1px solid #ddd; }
        .btn-edit { background: #4CAF50; color: white; padding: 6px 12px; border: none; border-radius: 4px; cursor: pointer; }
        .btn-delete { background: #f44336; color: white; padding: 6px 12px; border: none; border-radius: 4px; cursor: pointer; }

        
        .modal { 
            display: none; 
            position: fixed; 
            z-index: 1000; 
            left: 0; top: 0; 
            width: 100%; height: 100%; 
            background: rgba(0,0,0,0.7); 
            backdrop-filter: blur(5px);
        }
        .modal-content {
            background: white;
            margin: 5vh auto;
            position: relative;
            border-radius: 15px;
            width: 90%; max-width: 500px;
            height: 85vh;
            overflow: hidden;
        }
        .close-modal { 
            position: absolute; 
            right: 15px; top: 15px; 
            background: #ff6b6b; color: white; 
            border: none; width: 35px; height: 35px; 
            border-radius: 50%; cursor: pointer; 
            font-size: 20px; font-weight: bold; z-index: 101; 
        }
        #iframeRegistro { width: 100%; height: 100%; border: none; }
    </style>
</head>
<body>

    <div class="container">
        <div class="header">
            <h1>Panel de Administrador</h1>
            <div class="user-info">
                <span>Bienvenido, <%= nombreCompleto %></span>
                <button onclick="logout()" class="logout-btn">Cerrar Sesión</button>
            </div>
        </div>

        <div class="stats">
            <div class="stat-box"><h4>Total Usuarios</h4><div class="number" id="totalUsuarios">0</div></div>
            <div class="stat-box"><h4>Pacientes</h4><div class="number" id="totalPacientes">0</div></div>
            <div class="stat-box"><h4>Médicos</h4><div class="number" id="totalMedicos">0</div></div>
            <div class="stat-box"><h4>Admins</h4><div class="number" id="totalAdmins">0</div></div>
        </div>
    <div class="content-section">         
            <div class="section-header">
                <h2>Gestión de Usuarios</h2>
                <div class="search-container">
                    <input type="text" id="inputBuscarCedula" placeholder="Buscar por cédula..." 
                           style="padding: 8px; border-radius: 5px; border: 1px solid #ccc;">
                    <button onclick="buscarUsuarioPorCedula()" class="btn-primary" style="background: #1e3c72;">Buscar</button>
                    <button onclick="cargarUsuarios()" class="btn-edit">Limpiar</button>
                    <button onclick="mostrarModalAgregar()" class="btn-primary">+ Nuevo Usuario</button>
                </div>
            </div> <div id="tablaUsuarios">
                <div style="text-align: center; padding: 20px;">Cargando usuarios...</div>
            </div>
        </div>
    <div id="modalUsuario" class="modal">
        <div class="modal-content">
            <button onclick="cerrarModal()" class="close-modal">&times;</button>
            <iframe src="about:blank" id="iframeRegistro"></iframe>
        </div>
    </div>

    <script>
    document.addEventListener('DOMContentLoaded', cargarUsuarios);

    // Cargar datos desde la API
    async function cargarUsuarios() {
        try {
            const response = await fetch('/GestionUsuariosWeb/api/usuarios/');
            const result = await response.json();

            console.log('Respuesta de la API:', result);

            if (result.success && result.data) {
                renderizarTabla(result.data); 
                actualizarEstadisticas(result.data);
            } else {
                console.error('No se encontraron usuarios');
                document.getElementById('tablaUsuarios').innerHTML = 
                    '<div style="color: red;">No se encontraron usuarios</div>';
            }
        } catch (error) {
            console.error('Error:', error);
            document.getElementById('tablaUsuarios').innerHTML = 
                '<div style="color: red;">Error al cargar usuarios</div>';
        }
    }


    function renderizarTabla(usuarios) {
        var tablaDiv = document.getElementById('tablaUsuarios');
        var html = '<table><thead><tr><th>ID</th><th>Nombre</th><th>Correo</th><th>Rol</th><th>Acciones</th></tr></thead><tbody>';

        usuarios.forEach(function(u) {
            var idReal = u.idUsuario; 
            var rolTexto = (u.idRol == 3) ? 'Admin' : ((u.idRol == 2) ? 'Médico' : 'Paciente');

            html += '<tr>';
            html += '<td>' + idReal + '</td>';
            html += '<td>' + u.nombre + ' ' + u.apellido + '</td>';
            html += '<td>' + u.correo + '</td>';
            html += '<td>' + rolTexto + '</td>';
            html += '<td>';
            html += '<button class="btn-edit" onclick=\'prepararEdicion(' + JSON.stringify(u) + ')\'>Modificar</button> ';
            html += '<button class="btn-delete" onclick="eliminarUsuario(' + idReal + ')">Eliminar</button>';

            html += '</td>';
            html += '</tr>';
        });

        html += '</tbody></table>';
        tablaDiv.innerHTML = html;
    }
    
    function prepararEdicion(usuario) {
        const modal = document.getElementById('modalUsuario');
        const iframe = document.getElementById('iframeRegistro');

        modal.style.display = 'block';
        iframe.src = 'registro.jsp';

        iframe.onload = function() {
            const doc = iframe.contentDocument || iframe.contentWindow.document;

            setTimeout(() => {
                const setVal = (id, val) => {
                    const el = doc.getElementById(id);
                    if (el) el.value = (val !== undefined && val !== null) ? val : "";
                };

                setVal('nombre', usuario.nombre);
                setVal('apellido', usuario.apellido);
                setVal('correo', usuario.correo);
                setVal('cedula', usuario.cedula);
                setVal('telefono', usuario.telefono);
                setVal('edad', usuario.edad);
                setVal('idUsuario', usuario.idUsuario || usuario.id);
                setVal('idRol', usuario.idRol || '1');
                const divRol = doc.getElementById('contenedorRol');
                if (divRol) divRol.style.display = 'block';

                const divPass = doc.getElementById('contenedorPassword');
                if (divPass) {
                    divPass.style.display = 'none'; 
                    const inputsPass = divPass.querySelectorAll('input');
                    inputsPass.forEach(input => { 
                        input.removeAttribute('required'); 
                        input.value = ""; 
                    });
                }
                const btn = doc.querySelector('.botons');
                if (btn) btn.innerHTML = "Actualizar Usuario";
            }, 150); 
        };
    }
    async function buscarUsuarioPorCedula() {
        const cedulaInput = document.getElementById('inputBuscarCedula');
        const cedula = cedulaInput.value.trim();

        if (!cedula) {
            alert('Por favor, ingresa un número de cédula.');
            return;
        }

        const url = "/GestionUsuariosWeb/api/usuarios/buscar/" + cedula;

        try {
            const response = await fetch(url);
            const result = await response.json();

            if (result.success && result.data) {
                const listaParaRenderizar = Array.isArray(result.data) ? result.data : [result.data];

                if (listaParaRenderizar.length > 0 && listaParaRenderizar[0] !== null) {
                    renderizarTabla(listaParaRenderizar);
                } else {
                    alert('No se encontró ningún usuario con esa cédula.');
                }
            } else {
                alert('Usuario no encontrado.');
            }
        } catch (error) {
            console.error('Error en la búsqueda:', error);
            alert('Error al conectar con el servidor.');
        }
    }
    function mostrarModalAgregar() {
    const iframe = document.getElementById('iframeRegistro');
    iframe.src = 'registro.jsp';
    
    iframe.onload = function() {
        const doc = iframe.contentDocument || iframe.contentWindow.document;
        
        const divRol = doc.getElementById('contenedorRol');
        if (divRol) divRol.style.display = 'block';

        const divPass = doc.getElementById('contenedorPassword');
        if (divPass) divPass.style.display = 'block';
        if(doc.getElementById('idUsuario')) doc.getElementById('idUsuario').value = "0";
    };
    
    document.getElementById('modalUsuario').style.display = 'block';
}
    
    function guardadoExitoso() {
        alert("¡Usuario gestionado con éxito!");
        cerrarModal();
 }
    function cerrarModal() {
        document.getElementById('modalUsuario').style.display = 'none';
        document.getElementById('iframeRegistro').src = 'about:blank'; 
        cargarUsuarios();
}

    function eliminarUsuario(id) {
    if (!id) {
        console.error("Error: Se intentó eliminar sin un ID válido");
        return;
    }

    if (!confirm("¿Estás seguro de eliminar al usuario con ID: " + id + "?")) {
        return;
    }

    var urlFinal = "/GestionUsuariosWeb/api/auth/eliminar_usuario?id=" + id;
    
    console.log("DESPACHANDO PETICIÓN A:", urlFinal); 
    fetch(urlFinal, {
        method: 'POST' 
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            alert("Usuario eliminado correctamente");
            cargarUsuarios();
        } else {
            alert("Error del servidor: " + data.message);
        }
    })
    .catch(error => {
        console.error("Error en la petición:", error);
        alert("Error de red al intentar eliminar");
    });
}
    function actualizarEstadisticas(usuarios) {
        document.getElementById('totalUsuarios').innerText = usuarios.length;
        document.getElementById('totalMedicos').innerText = usuarios.filter(u => u.idRol == 2).length;
        document.getElementById('totalAdmins').innerText = usuarios.filter(u => u.idRol == 3).length;
        document.getElementById('totalPacientes').innerText = usuarios.filter(u => u.idRol == 1).length;
    }

    function logout() {
        if(confirm("¿Cerrar sesión?")) {
            window.location.href = 'login.jsp';
        }
    }
</script>
</body>
</html>