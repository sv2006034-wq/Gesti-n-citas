<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Integer userId = null;
    String nombreCompleto = "";
    
    if (session.getAttribute("usuario") != null) {
        com.hospital.modelo.Usuario userObj = (com.hospital.modelo.Usuario) session.getAttribute("usuario");
        userId = userObj.getIdUsuario();
        nombreCompleto = userObj.getNombre() + " " + userObj.getApellido();
    } else {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="/GestionUsuariosWeb/interfazes/favicon.png.png?v=2">
    <title>Portal del Paciente - Sistema Hospital</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: "Montserrat", sans-serif;
            background: linear-gradient(135deg, #4A90E2 0%, #5B9BD5 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .header {
            background: white;
            border-radius: 15px;
            padding: 20px 35px;
            margin-bottom: 30px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h1 {
            color: #4A90E2;
            font-size: 28px;
            font-weight: 700;
        }

        .user-section {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .user-name {
            color: #333;
            font-weight: 600;
        }

        .profile-menu {
            position: relative;
        }

        .profile-icon {
            width: 45px;
            height: 45px;
            background: #4A90E2;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.3s;
            color: white;
            font-size: 24px;
            font-weight: bold;
        }

        .profile-icon:hover {
            background: #357ABD;
            transform: scale(1.05);
        }

        .dropdown-menu {
            display: none;
            position: absolute;
            top: 55px;
            right: 0;
            background: white;
            border-radius: 10px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
            min-width: 200px;
            z-index: 1000;
            overflow: hidden;
        }

        .dropdown-menu.active {
            display: block;
            animation: fadeIn 0.3s;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .dropdown-item {
            padding: 15px 20px;
            cursor: pointer;
            transition: background 0.2s;
            display: flex;
            align-items: center;
            gap: 12px;
            color: #333;
            font-weight: 500;
        }

        .dropdown-item:hover {
            background: #f0f7ff;
        }

        .dropdown-item:not(:last-child) {
            border-bottom: 1px solid #eee;
        }

        .cards-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 30px;
            margin-bottom: 30px;
        }

        .card {
            background: white;
            border-radius: 15px;
            padding: 40px 30px;
            text-align: center;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            transition: all 0.3s;
            cursor: pointer;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);
        }

        .card-icon {
            width: 200px;
            height: 180px;
            margin: 0 auto 20px;
            background: #f0f7ff;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .card h3 {
            color: #4A90E2;
            font-size: 22px;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .card p {
            color: #666;
            margin-bottom: 25px;
            line-height: 1.6;
        }

        .card-btn {
            background: linear-gradient(135deg, #4A90E2 0%, #5B9BD5 100%);
            color: white;
            padding: 12px 30px;
            border-radius: 25px;
            border: none;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(74, 144, 226, 0.3);
        }

        .card-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(74, 144, 226, 0.4);
        }

        .modal {
            display: none;
            position: fixed;
            z-index: 2000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.7);
            backdrop-filter: blur(5px);
            overflow-y: auto;
        }

        .modal-content {
            background: white;
            margin: 5vh auto;
            border-radius: 15px;
            width: 90%;
            max-width: 600px;
            max-height: none;
            overflow: visible;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
            position: relative;
            display: Flex;
            flex-direction: column;
        }
        .modal-content::-webkit-scrollbar {
            width: 6px;
         }
        #modalAgendar {
            overflow-y: visible; 
            padding:30px
        }
        .modal-header {
            background: linear-gradient(135deg, #4A90E2 0%, #5B9BD5 100%);
            color: white;
            padding: 25px 30px;
            border-radius: 15px 15px 0 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .modal-header h2 {
            margin: 0;
            font-size: 24px;
        }

        .close-btn {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: white;
            font-size: 28px;
            cursor: pointer;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s;
        }

        .close-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: rotate(90deg);
        }

        .modal-body {
            padding: 30px;
        }

        /* Formulario */
        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 600;
        }

        .form-group input,
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            font-family: "Montserrat", sans-serif;
            transition: border 0.3s;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            outline: none;
            border-color: #4A90E2;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }

        /* Tabla de citas */
        .citas-list {
            margin-top: 20px;
        }

        .cita-item {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 12px;
            border-left: 4px solid #4A90E2;
        }

        .cita-item h4 {
            color: #4A90E2;
            margin-bottom: 8px;
        }

        .cita-item p {
            color: #666;
            margin: 5px 0;
            font-size: 14px;
        }

        .cita-actions {
            margin-top: 10px;
            display: flex;
            gap: 10px;
        }

        .btn-small {
            padding: 6px 15px;
            border-radius: 5px;
            border: none;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
        }

        .btn-edit {
            background: #4CAF50;
            color: white;
        }

        .btn-delete {
            background: #f44336;
            color: white;
        }

        .loading {
            text-align: center;
            padding: 40px;
            color: #4A90E2;
        }

        .img-icon {
           width: 180px;         
           height: 160px;         
           object-fit: cover;      
           border-radius: 10px;   
        }
        @media (max-width: 768px) {
            .header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }

            .cards-container {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header">
            <h1>Portal del Paciente</h1>
            <div class="user-section">
                <span class="user-name" id="userName">Cargando...</span>
                <div class="profile-menu">
                    <div class="profile-icon" onclick="toggleMenu()">👤</div>
                    <div class="dropdown-menu" id="profileMenu">
                        <div class="dropdown-item" onclick="verPerfil()">
                            Ver Perfil
                        </div>
                        <div class="dropdown-item" onclick="editarPerfil()">
                            Editar Perfil
                        </div>
                        <div class="dropdown-item" onclick="cambiarContrasena()">
                            Cambiar Contraseña
                        </div>
                        <div class="dropdown-item" onclick="cerrarSesion()">
                            Cerrar Sesión
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Cards -->
        <div class="cards-container">
            <div class="card" onclick="mostrarModalAgendar()">
                <div class="card-icon">
                    <img src="interfazes/1.jpg" alt="Agendar" class="img-icon">
                </div>
                <h3>Agendar Cita</h3>
                <p>Solicita una nueva cita médica de forma rápida y sencilla</p>
                <button class="card-btn">Agendar Ahora</button>
            </div>

            <div class="card" onclick="mostrarModalModificar()">
                <div class="card-icon">
                    <img src="interfazes/3.jpg" alt="Modificar" class="img-icon">
                </div>
                <h3>Modificar Cita</h3>
                <p>Gestiona y actualiza tus citas médicas programadas</p>
                <button class="card-btn">Ver Mis Citas</button>
            </div>

            <div class="card" onclick="mostrarModalHistorial()">
                <div class="card-icon">
                    <img src="interfazes/6.jpg" alt="Historial" class="img-icon">
                </div>
                <h3>Consultar Historial</h3>
                <p>Revisa el historial completo de tus citas médicas</p>
                <button class="card-btn">Ver Historial</button>
            </div>
        </div>
    </div>

    <!-- Modal Agendar Cita -->
    <div id="modalAgendar" class="modal">
    <div class="modal-content" style="max-width: 1000px; padding: 0; overflow: hidden; border-radius: 20px;">
        <div style="display: grid; grid-template-columns: 1fr 1.5fr; min-height: 600px;">
            
            <div style="background: linear-gradient(135deg, #2dd4bf 0%, #0891b2 100%); color: white; padding: 40px; display: flex; flex-direction: column; justify-content: center; position: relative;">
                <button class="close-btn" onclick="cerrarModal('modalAgendar')" style="position: absolute; top: 20px; left: 20px;">&times;</button>
                
                <div style="font-size: 60px; margin-bottom: 20px;">📅</div>
                <h2 style="font-size: 32px; font-weight: 700; margin-bottom: 15px;">Agenda tu cita</h2>
                <p style="opacity: 0.9; line-height: 1.6; font-size: 16px;">
                    Para brindarte la mejor atención personalizada, déjanos tus datos o contáctanos vía WhatsApp.
                </p>
                <div style="margin-top: 30px; display: flex; flex-direction: column; gap: 15px;">
                    <div style="display: flex; align-items: center; gap: 10px;">🕒 Lun-Vie 8:00 AM - 6:00 PM</div>
                    <div style="display: flex; align-items: center; gap: 10px;">📞 +57 300 123 4567</div>
                    <div style="display: flex; align-items: center; gap: 10px;">📧 contacto@clinica.com</div>
                </div>
            </div>

            <div style="padding: 40px; background: white; overflow-y: auto; max-height: 90vh;">
                <h3 style="font-size: 24px; color: #333; margin-bottom: 5px;">Agendar Cita</h3>
                <p style="color: #666; font-size: 14px; margin-bottom: 25px;">Todos los campos con <span style="color: red;">*</span> son obligatorios</p>

                <form id="formAgendar" onsubmit="agendarCita(event)">
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-bottom: 15px;">
                        <div class="form-group">
                            <label>Nombre <span style="color: red;">*</span></label>
                            <input type="text" id="nombreAgendar" required placeholder="Tu nombre">
                        </div>
                        <div class="form-group">
                            <label>Apellido <span style="color: red;">*</span></label>
                            <input type="text" id="apellidoAgendar" required placeholder="Tu apellido">
                        </div>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-bottom: 15px;">
                        <div class="form-group">
                            <label>Edad <span style="color: red;">*</span></label>
                            <input type="number" id="edadAgendar" required min="1" max="120">
                        </div>
                        <div class="form-group">
                            <label>Teléfono Celular <span style="color: red;">*</span></label>
                            <input type="tel" id="telefonoAgendar" required placeholder="300 000 0000" pattern="[0-9]{10}">
                        </div>
                    </div>
                    <div class="form-group" style="margin-bottom: 15px;">
                        <label>Correo Electrónico <span style="color: red;">*</span></label>
                        <input type="email" id="correoAgendar" required placeholder="ejemplo@correo.com">
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-bottom: 15px;">
                        <div class="form-group">
                            <label>Tipo Documento <span style="color: red;">*</span></label>
                            <select id="tipoDocAgendar" required>
                                <option value="CC">Cédula (CC)</option>
                                <option value="TI">Tarjeta (TI)</option>
                                <option value="Pasaporte">Pasaporte</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Número <span style="color: red;">*</span></label>
                            <input type="text" id="numDocAgendar" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Motivo <span style="color: red;">*</span></label>
                        <textarea id="motivoAgendar" required placeholder="Describe el motivo..." style="height: 80px;"></textarea>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-bottom: 20px;">
                        <div class="form-group">
                            <label>Fecha <span style="color: red;">*</span></label>
                            <input type="date" id="fechaAgendar" required>
                        </div>
                        <div class="form-group">
                            <label>Hora <span style="color: red;">*</span></label>
                            <input type="time" id="horaAgendar" required>
                        </div>
                    </div>

                    <button type="submit" class="card-btn" style="width: 100%; background: #14b8a6; padding: 15px; margin-bottom: 20px;">
                        Confirmar Cita
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

    <!-- Modal Modificar Cita -->

    <div id="modalModificar" class="modal">
        <div class="modal-content" style="max-width: 900px;">
            <div class="modal-header">
                <div style="display: flex; align-items: center; gap: 15px;">
                    <span style="font-size: 30px;">✏️</span>
                    <div>
                        <h2 style="margin:0;">Modificar Cita</h2>
                        <p style="font-size: 14px; opacity: 0.9; margin:0;">Selecciona una cita para modificar</p>
                    </div>
                </div>
                <button class="close-btn" onclick="cerrarModal('modalModificar')">&times;</button>
            </div>
            <div class="modal-body" style="background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%); padding: 20px; max-height: 70vh; overflow-y: auto;">
                <div id="listaCitas" class="citas-list">
                    <div class="loading" style="color: white;">Cargando tus citas...</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Editar Cita -->
    <div id="modalEditarCita" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h2>✏️ Editar Cita</h2>
                <button class="close-btn" onclick="cerrarModal('modalEditarCita')">&times;</button>
            </div>
            <div class="modal-body">
                <form id="formEditar" onsubmit="guardarCambiosCita(event)">
                    <input type="hidden" id="idCitaEditar">
                    <div class="form-group">
                        <label>Fecha:</label>
                        <input type="date" id="fechaEditar" required>
                    </div>
                    <div class="form-group">
                        <label>Hora:</label>
                        <input type="time" id="horaEditar" required>
                    </div>
                    <div class="form-group">
                        <label>Motivo:</label>
                        <textarea id="motivoEditar" required></textarea>
                    </div>
                    
                    <button type="submit" class="card-btn" style="width: 100%;">Guardar Cambios</button>
                </form>
            </div>
        </div>
    </div>
    <!-- modal ver historial -->
    <div id="modalHistorial" class="modal">
        <div class="modal-content" style="max-width: 800px;">
            <div class="modal-header" style="background: linear-gradient(135deg, #6366f1 0%, #4338ca 100%); color: white; padding: 20px; display: flex; justify-content: space-between; align-items: center; border-radius: 15px 15px 0 0;">
                <div style="display: flex; align-items: center; gap: 15px;">
                    <span style="font-size: 30px;">📋</span>
                    <div>
                        <h2 style="margin:0;">Mi Historial</h2>
                        <p style="font-size: 14px; opacity: 0.9; margin:0;">Registro de todas tus citas</p>
                    </div>
                </div>
                <button class="close-btn" onclick="cerrarModal('modalHistorial')" style="background:none; border:none; color:white; font-size:24px; cursor:pointer;">&times;</button>
            </div>
            <div class="modal-body" style="padding: 20px; max-height: 70vh; overflow-y: auto; background: #f8fafc;">
                <div id="contenidoHistorial">
                    <p style="text-align:center; color:#666;">Cargando historial...</p>
                </div>
            </div>
        </div>
    </div>
<!-- Modal Ver Perfil -->
<div id="modalPerfil" class="modal">
    <div class="modal-content" style="max-width: 500px;">
        <div class="modal-header">
            <h2> Mi Perfil</h2>
            <button class="close-btn" onclick="cerrarModal('modalPerfil')">&times;</button>
        </div>
        <div class="modal-body" style="padding: 30px;">
            <!-- Foto de perfil (inicial) -->
            <div style="text-align: center; margin-bottom: 30px;">
                <div id="perfilInicial" style="width: 100px; height: 100px; background: linear-gradient(135deg, #4A90E2 0%, #5B9BD5 100%); border-radius: 50%; display: inline-flex; align-items: center; justify-content: center; font-size: 48px; color: white; font-weight: bold; margin: 0 auto;">
                    ?
                </div>
                <h3 id="perfilNombreCompleto" style="margin-top: 15px; color: #333; font-size: 24px;">Cargando...</h3>
                <p id="perfilCorreo" style="color: #666; margin-top: 5px;">---</p>
            </div>

            <!-- Información del perfil -->
            <div style="background: #f8f9fa; padding: 20px; border-radius: 10px; margin-bottom: 20px;">
                <div style="margin-bottom: 15px; padding-bottom: 15px; border-bottom: 1px solid #e0e0e0;">
                    <span style="color: #666; font-size: 14px; display: block; margin-bottom: 5px;">Cédula</span>
                    <span id="perfilCedula" style="color: #333; font-weight: 600; font-size: 16px;">---</span>
                </div>
                <div style="margin-bottom: 15px; padding-bottom: 15px; border-bottom: 1px solid #e0e0e0;">
                    <span style="color: #666; font-size: 14px; display: block; margin-bottom: 5px;">Teléfono</span>
                    <span id="perfilTelefono" style="color: #333; font-weight: 600; font-size: 16px;">---</span>
                </div>
                <div style="margin-bottom: 15px; padding-bottom: 15px; border-bottom: 1px solid #e0e0e0;">
                    <span style="color: #666; font-size: 14px; display: block; margin-bottom: 5px;">Edad</span>
                    <span id="perfilEdad" style="color: #333; font-weight: 600; font-size: 16px;">---</span>
                </div>
                <div>
                    <span style="color: #666; font-size: 14px; display: block; margin-bottom: 5px;">Rol</span>
                    <span id="perfilRol" style="color: #333; font-weight: 600; font-size: 16px;">---</span>
                </div>
            </div>

            <button onclick="mostrarEditarPerfil()" class="card-btn" style="width: 100%; margin-bottom: 10px;">
                 Editar Perfil
            </button>
        </div>
    </div>
</div>

<!-- Modal Editar Perfil -->
<div id="modalEditarPerfil" class="modal">
    <div class="modal-content" style="max-width: 600px;">
        <div class="modal-header">
            <h2>✏️ Editar Perfil</h2>
            <button class="close-btn" onclick="cerrarModal('modalEditarPerfil')">&times;</button>
        </div>
        <div class="modal-body">
            <form id="formEditarPerfil" onsubmit="guardarCambioPerfil(event)">
            <input type="hidden" id="idUsuarioActual" value="${sessionScope.usuario.idUsuario}">
    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
        <div class="form-group">
            <label>Nombre *</label>
            <input type="text" id="editNombre" required>
        </div>
        <div class="form-group">
            <label>Apellido *</label>
            <input type="text" id="editApellido" required>
        </div>
    </div> 

    <div class="form-group">
        <label>Teléfono *</label>
        <input type="tel" id="editTelefono" required pattern="[0-9]{10}" placeholder="3001234567">
    </div>

    <div class="form-group">
        <label>Correo *</label>
        <input type="email" id="editCorreo" required>
    </div>

    <div class="form-group">
        <label>Edad *</label>
        <input type="number" id="editEdad" required min="1" max="120">
    </div>

    <div class="form-group">
    <label>Cédula (No editable)</label>
    <input type="text" id="editCedula" name="cedula" value="${usuario.cedula}" readonly style="background: #f0f0f0; cursor: not-allowed;">
    </div>

    <div style="border-top: 2px solid #e0e0e0; padding-top: 20px; margin-top: 20px;">
        <button type="button" onclick="toggleSeccionPassword()" style="background: none; border: none; color: #4A90E2; cursor: pointer; font-weight: bold; padding: 0;">
            ¿Deseas cambiar tu contraseña?
        </button>

        <div id="wrapperPassword" style="display: none; margin-top: 15px;">
            <p style="color: #666; font-size: 14px; margin-bottom: 15px;">Introduce tu nueva contraseña abajo:</p>

            <div class="form-group">
                <label>Nueva Contraseña</label>
                <input type="password" id="editContrasena" minlength="6" placeholder="Mínimo 6 caracteres">
            </div>

            <div class="form-group">
                <label>Confirmar Contraseña</label>
                <input type="password" id="editConfirmarContrasena" minlength="6">
            </div>
        </div> 
    </div> 

    <button type="submit" class="card-btn" style="width: 100%; margin-top: 20px;">
        Guardar Cambios
    </button>
</form>
    </div>        
 <script>
    // ID del usuario actual
   const idUsuarioActual = '<%= session.getAttribute("usuario") != null ? ((com.hospital.modelo.Usuario)session.getAttribute("usuario")).getIdUsuario() : "" %>';
   const cedulaSesion = '<%= session.getAttribute("usuario") != null ? ((com.hospital.modelo.Usuario)session.getAttribute("usuario")).getCedula() : "" %>';
    console.log("ID Usuario desde sesión:", idUsuarioActual);
    document.addEventListener('DOMContentLoaded', () => {
       console.log('ID Usuario desde sesión:', idUsuarioActual);
       document.getElementById('userName').textContent = '<%= nombreCompleto %>';
   });
   
    function mostrarModalAgendar() {
      const modal = document.getElementById('modalAgendar');
         if (modal) modal.style.display = 'block';
    }

    async function mostrarModalModificar() {
        const modal = document.getElementById('modalModificar');
        if (modal) {
            modal.style.display = 'block';
            cargarCitasUsuario();
        }
    }
   async function mostrarModalHistorial() {
        const modal = document.getElementById('modalHistorial');
        const container = document.getElementById('contenidoHistorial');

        if (modal) modal.style.display = 'block';
        if (!idUsuarioActual) return;

        try {
            const response = await fetch('/GestionUsuariosWeb/api/citas/usuario/' + idUsuarioActual);
            const result = await response.json();

            if (result.success && result.data) {
                if (result.data.length === 0) {
                    container.innerHTML = '<p style="text-align:center; padding:20px; color:#64748b;">No hay registros en tu historial.</p>';
                    return;
                }

                let html = '<table style="width:100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; font-size: 14px;">';
                html += '<thead style="background: #f1f5f9; text-align: left;">';
                html += '<tr>';
                html += '<th style="padding: 12px; border-bottom: 2px solid #e2e8f0; color: #475569;"># ID</th>'; // Nueva columna
                html += '<th style="padding: 12px; border-bottom: 2px solid #e2e8f0; color: #475569;">Fecha</th>';
                html += '<th style="padding: 12px; border-bottom: 2px solid #e2e8f0; color: #475569;">Hora</th>';
                html += '<th style="padding: 12px; border-bottom: 2px solid #e2e8f0; color: #475569;">Servicio</th>';
                html += '<th style="padding: 12px; border-bottom: 2px solid #e2e8f0; color: #475569;">Estado</th>';
                html += '</tr></thead><tbody>';

                result.data.forEach(function(cita) {
                    const esCancelada = (cita.estado === 'Cancelada');
                    const badgeColor = esCancelada ? '#ef4444' : '#166534';
                    const badgeBg = esCancelada ? '#fee2e2' : '#dcfce7';

                    html += '<tr style="border-bottom: 1px solid #f1f5f9; transition: background 0.2s;" onmouseover="this.style.background=\'#f8fafc\'" onmouseout="this.style.background=\'white\'">';
                    html += '<td style="padding: 12px; font-weight: bold; color: #6366f1;">#' + cita.idCita + '</td>';

                    html += '<td style="padding: 12px;">' + cita.fecha + '</td>';
                    html += '<td style="padding: 12px;">' + cita.hora + '</td>';
                    html += '<td style="padding: 12px;">' + cita.motivo + '</td>';
                    html += '<td style="padding: 12px;">';
                    html += '<span style="color:' + badgeColor + '; background:' + badgeBg + '; padding:4px 10px; border-radius:12px; font-size:11px; font-weight:bold; display: inline-block; min-width: 70px; text-align: center;">';
                    html += (cita.estado || 'Activa');
                    html += '</span></td></tr>';
                });

                html += '</tbody></table>';
                container.innerHTML = html;
            }
        } catch (error) {
            console.error("Error al cargar historial:", error);
            container.innerHTML = '<p style="text-align:center; color:red; padding: 20px;">Error al conectar con el servidor.</p>';
        }
    }

  
    function cerrarModal(id) {
        const modal = document.getElementById(id);
        if (modal) modal.style.display = 'none';
            
    }

    async function agendarCita(e) {
        e.preventDefault();
        const cita = {
            nombre: document.getElementById('nombreAgendar').value,
            apellido: document.getElementById('apellidoAgendar').value,
            edad: parseInt(document.getElementById('edadAgendar').value),
            telefono: document.getElementById('telefonoAgendar').value,
            email: document.getElementById('correoAgendar').value,
            tipoDocumento: document.getElementById('tipoDocAgendar').value,
            numeroDocumento: document.getElementById('numDocAgendar').value,
            fecha: document.getElementById('fechaAgendar').value,
            hora: document.getElementById('horaAgendar').value,
            motivo: document.getElementById('motivoAgendar').value,
            idUsuarios: parseInt(idUsuarioActual),
            idNotificacion: 1
        };

        try {
            const response = await fetch('/GestionUsuariosWeb/api/citas', {
                method: 'POST',
                headers: {'Content-Type': 'application/json'},
                body: JSON.stringify(cita)
            });
            const result = await response.json();
            if (result.success) {
                alert('¡Cita agendada exitosamente!');
                location.reload(); 
            }
            cerrarModal('modalAgendar'); 
            document.getElementById('formAgendar').reset();
            if (typeof cargarCitasUsuario === "function") {
                cargarCitasUsuario(); 
            }else {
                alert(result.error || 'Error al agendar');
            }
        } catch (error) {
            alert('Error de conexión');
        }
    }

   async function cargarCitasUsuario() {
    const container = document.getElementById('listaCitas');

    if (!idUsuarioActual || idUsuarioActual === "") {
        console.error("Error: idUsuarioActual no definido.");
        return;
    }

    try {
        const url = `/GestionUsuariosWeb/api/citas/usuario/\${idUsuarioActual}`;
        const response = await fetch(url);

        if (!response.ok) throw new Error(`Error HTTP: \${response.status}`);

        const result = await response.json();

        if (result.success && result.data) {
            let html = '';

            if (result.data.length === 0) {
                html = '<div style="text-align:center; padding:40px; color:#64748b;">No tienes citas activas.</div>';
            } else {
                result.data.forEach(cita => {
                    const esCancelada = cita.estado === 'Cancelada';
                    const esAtendida = cita.estado === 'Atendida';
                    const esModificable = !esCancelada && !esAtendida;

                    let colorEstado = '#166534'; 
                    let bgEstado = '#dcfce7';

                    if (esCancelada) {
                        colorEstado = '#ef4444';
                        bgEstado = '#fee2e2';
                    } else if (esAtendida) {
                        colorEstado = '#3b82f6';
                        bgEstado = '#dbeafe';
                    }

                    let botonesHTML = '';
                    if (esModificable) {
                        botonesHTML = '<button onclick="abrirEdicion(\'' + cita.idCita + '\', \'' + cita.fecha + '\', \'' + cita.hora + '\', \'' + cita.motivo + '\')" style="background:#2563eb; color:white; border:none; padding:8px 12px; border-radius:8px; cursor:pointer;">Editar</button>' +
                                      '<button onclick="eliminarCita(\'' + cita.idCita + '\')" style="background:white; color:#ef4444; border:1px solid #ef4444; padding:8px 12px; border-radius:8px; cursor:pointer; margin-left:8px;">Cancelar</button>';
                    } else {
                        const textoEstado = esAtendida ? 'Cita Finalizada' : 'Cancelada';
                        botonesHTML = '<span style="color: #94a3b8; font-style: italic; font-size: 13px;">' + textoEstado + '</span>';
                    }

                    html += `
                    <div style="background: white; border-radius: 16px; padding: 20px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 4px 6px rgba(0,0,0,0.1); margin-bottom:15px; border: 1px solid #e2e8f0; opacity: \${esModificable ? '1' : '0.8'};">
                        <div style="flex: 1; display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px;">
                            <div>
                                <small style="color:#3b82f6; font-weight:bold;">SERVICIO</small><br>
                                <b style="\${esCancelada ? 'text-decoration: line-through; color: #94a3b8;' : ''}">\${cita.motivo}</b>
                            </div>
                            <div><small style="color:#94a3b8;">FECHA</small><br><span>\${cita.fecha}</span></div>
                            <div>
                                <small style="color:#94a3b8;">ESTADO</small><br>
                                <span style="color:\${colorEstado}; background:\${bgEstado}; padding:2px 8px; border-radius:10px; font-size:12px; font-weight: bold;">
                                    \${cita.estado || 'Activa'}
                                </span>
                            </div>
                        </div>
                        <div style="display: flex; gap: 8px; align-items: center;">
                            \${botonesHTML}
                        </div>
                    </div>`;
                });
            }
            container.innerHTML = html;
        }
    } catch (error) {
        console.error("Error cargando citas:", error);
        if (container) container.innerHTML = '<div style="color:red; text-align:center; padding:20px;">No se pudieron cargar las citas.</div>';
    }
}

    function toggleMenu() {
        const menu = document.getElementById('profileMenu');
        if(menu) menu.classList.toggle('active');
    }
    function toggleSeccionPassword() {
        const wrapper = document.getElementById('wrapperPassword');
        const estaOculto = wrapper.style.display === 'none';

        wrapper.style.display = estaOculto ? 'block' : 'none';

        if (!estaOculto) {
            document.getElementById('editContrasena').value = '';
            document.getElementById('editConfirmarContrasena').value = '';
        }
    }
    function abrirEdicion(id, fecha, hora, motivo) {
        if(document.getElementById('idCitaEditar')) {
            document.getElementById('idCitaEditar').value = id;
            document.getElementById('fechaEditar').value = fecha;
            document.getElementById('horaEditar').value = hora;
            document.getElementById('motivoEditar').value = motivo;
            document.getElementById('modalEditarCita').style.display = 'block';
        }
    }
    async function guardarCambiosCita(event) {
        event.preventDefault(); 

        const idCita = document.getElementById('idCitaEditar').value;
        const fecha = document.getElementById('fechaEditar').value;
        const hora = document.getElementById('horaEditar').value;
        const motivo = document.getElementById('motivoEditar').value;

        if (!idCita || idCita === "") {
            alert("Error: No se pudo obtener el ID de la cita.");
            return;
        }

        const datosActualizados = {
            idCita: parseInt(idCita),
            idUsuarios: parseInt(idUsuarioActual),
            fecha: fecha,
            hora: hora,
            motivo: motivo
        };

        const url = "/GestionUsuariosWeb/api/citas/" + idCita; 
        console.log("Enviando a URL:", url); 

        try {
            const response = await fetch(url, {
                method: 'PUT',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(datosActualizados)
            });

            if (response.ok) {
                alert("Cita actualizada con exito");
                location.reload(); 
            } else {

                const textoError = await response.text();
                console.error("Respuesta del servidor:", textoError);
                alert("Error en el servidor (405). Revisa que el ID " + idCita + " sea correcto.");
            }
        } catch (error) {
            console.error("Error en la petición:", error);
            alert("Error de conexion.");
        }
    }

    async function eliminarCita(id) {
        if(!confirm('¿Deseas cancelar esta cita?')) return;
        try {
            const res = await fetch(`/GestionUsuariosWeb/api/citas/\${id}`, { method: 'DELETE' });
            if(res.ok) { alert('Cita cancelada'); cargarCitasUsuario(); }
        } catch (e) { alert('Error al cancelar'); }
        }

        async function verPerfil() {
        toggleMenu();

        const userId = "<%= userId %>"; 

        if (!userId || userId === 'null' || userId === '') {
            alert('Error: No se encontró el ID del usuario en la sesión');
            return;
        }

        console.log('Buscando perfil para el ID real:', userId);

        try {
            const url = "/GestionUsuariosWeb/api/usuarios/" + userId;
            console.log('URL SOLICITADA:', url); 

            const response = await fetch(url);

            if (!response.ok) {
                throw new Error('Error en la respuesta del servidor');
            }

            const result = await response.json();

            if (result.success && result.data) {
                const user = result.data; 

                console.log("Datos recibidos del usuario:", user);

                document.getElementById('perfilNombreCompleto').textContent = (user.nombre || '') + " " + (user.apellido || '');
                document.getElementById('perfilCorreo').textContent = user.correo || user.email || '---';
                document.getElementById('perfilCedula').textContent = user.cedula || user.numeroDocumento || '---';
                document.getElementById('perfilTelefono').textContent = user.telefono || user.telefonoCelular || '---';
                document.getElementById('perfilEdad').textContent = user.edad ? user.edad + " años" : '---';

                document.getElementById('perfilRol').textContent = user.rol || "Paciente";

                const rolLabel = document.getElementById('perfilRol');
                if(rolLabel) rolLabel.textContent = user.rol || "Paciente";

                const inicial = user.nombre ? user.nombre.charAt(0).toUpperCase() : '?';
                document.getElementById('perfilInicial').textContent = inicial;

                document.getElementById('modalPerfil').style.display = 'block';
            } else {
                alert("No se pudieron cargar los datos del usuario.");
            }
        } catch (error) {
            console.error('Error en el fetch:', error);
            alert("Error de conexión al obtener el perfil.");
        }
    }

    async function mostrarEditarPerfil() {
        cerrarModal('modalPerfil');

        const userId = "<%= userId %>";

        if (!userId || userId === 'null' || userId === '') {
            alert('Error: No se encontró el ID del usuario');
            return;
        }

        try {
            const response = await fetch(`/GestionUsuariosWeb/api/usuarios/${userId}`);
            const result = await response.json();

            if (result.success && result.data) {
                const user = result.data;

                document.getElementById('editNombre').value = user.nombre || '';
                document.getElementById('editApellido').value = user.apellido || '';
                document.getElementById('editTelefono').value = user.telefono || '';
                document.getElementById('editCorreo').value = user.correo || '';
                document.getElementById('editEdad').value = user.edad || '';
                document.getElementById('editCedula').value = user.cedula || '';
                document.getElementById('editContrasena').value = '';
                document.getElementById('editConfirmarContrasena').value = '';
                document.getElementById('modalEditarPerfil').style.display = 'block';
            } else {
                alert('Error al cargar datos del usuario');
            }
        } catch (error) {
            console.error('Error:', error);
            alert('Error de conexión');
        }
    } 

async function guardarCambioPerfil(e) {
    const userId = "<%= userId %>";
    
    const usuarioActualizado = {
        idUsuario: parseInt(userId),
        nombre: document.getElementById('editNombre').value,
        apellido: document.getElementById('editApellido').value,
        telefono: document.getElementById('editTelefono').value,
        correo: document.getElementById('editCorreo').value,
        edad: parseInt(document.getElementById('editEdad').value),
        cedula: document.getElementById('editCedula').value,         
        contrasena: document.getElementById('editContrasena').value.trim() || null
    };

    if (!usuarioActualizado.contrasena) {
        delete usuarioActualizado.contrasena;
    }

    try {
        const response = await fetch(`/GestionUsuariosWeb/api/usuarios/${userId}`, {
            method: 'PUT',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(usuarioActualizado)
        });

        if (response.ok) {
            alert('¡Perfil actualizado!');
            location.reload();
        } else {
            const errorTxt = await response.text();
            console.error("Error servidor:", errorTxt);
            alert("Error al guardar: " + errorTxt);
        }

    } catch (error) {
        console.error('Error:', error);
    }
}
    function editarPerfil() {
        toggleMenu();
        mostrarEditarPerfil();
    }

    function cambiarContrasena() {
        toggleMenu();
        mostrarEditarPerfil();

        setTimeout(() => {
            const campo = document.getElementById('editContrasena');
            if (campo) {
                campo.scrollIntoView({ behavior: 'smooth', block: 'center' });
                campo.focus();
            }
        }, 300);
    }
    function cerrarSesion() { 
    if(confirm('¿Cerrar sesión?')) {
        window.location.href = "login.jsp"; 
        }
    }  
    window.onclick = function(event) {
        if (event.target.classList.contains('modal')) {
            event.target.style.display = 'none';
        }
    };
</script>
</body>
</html>

