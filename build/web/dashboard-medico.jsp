<%@page import="com.hospital.modelo.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page buffer="64kb" autoFlush="true" %>
<%
    Integer userId = 0;
    String nombreCompleto = "Usuario";

    Object userObjAttr = session.getAttribute("usuario");
    
    if (userObjAttr == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Usuario userObj = (Usuario) userObjAttr;
    
    if (userObj.getIdRol() != 2) {
        response.sendRedirect("login.jsp");
        return; 
    }

    userId = userObj.getIdUsuario();
    nombreCompleto = userObj.getNombre() + " " + userObj.getApellido();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="/GestionUsuariosWeb/interfazes/favicon.png.png?v=2">
    <title>Dashboard Médico - Hospital</title>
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
            padding: 20px;
        }

        .header {
            background: white;
            padding: 20px 30px;
            border-radius: 15px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .header h1 {
            color: #1e3c72;
            font-size: 28px;
        }

        .user-section {
            display: flex;
            align-items: center;
            gap: 15px;
            position: relative;
        }

        .user-info {
            text-align: right;
        }

        .user-name {
            font-weight: 600;
            color: #333;
            cursor: pointer;
            padding: 8px 15px;
            border-radius: 8px;
            transition: all 0.3s;
        }

        .user-name:hover {
            background: #f0f0f0;
        }

        .user-role {
            font-size: 12px;
            color: #666;
            background: #e3f2fd;
            padding: 3px 10px;
            border-radius: 12px;
            display: inline-block;
            margin-top: 5px;
        }

        .profile-menu {
            display: none;
            position: absolute;
            top: 60px;
            right: 0;
            background: white;
            border-radius: 12px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
            min-width: 200px;
            z-index: 9999;
            overflow: hidden;
        }

        .profile-menu.active {
            display: block;
            animation: slideDown 0.3s ease;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .menu-item {
            padding: 12px 20px;
            cursor: pointer;
            transition: background 0.2s;
            color: #333;
            display: flex;
            align-items: center;
            gap: 10px;
            border-bottom: 1px solid #f0f0f0;
        }

        .menu-item:last-child {
            border-bottom: none;
        }

        .menu-item:hover {
            background: #f5f5f5;
        }

        .cards-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
            clear: both;
        }

        .card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.15);
        }

        .card-icon {
            width: 100%;           
            height: 160px;         
            margin-bottom: 20px;
            background: #f0f7ff;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }
        .img-icon {
            width: 100%;           
            height: 100%;          
            object-fit: cover;     
            transition: transform 0.3s ease;
        }
        .card h2 {
            color: #1e3c72;
            margin-bottom: 10px;
            font-size: 22px;
        }

        .card p {
            color: #666;
            line-height: 1.6;
        }

        .card-btn {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            margin-top: 15px;
            transition: all 0.3s;
            width: 100%;
        }

        .card-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 4px 12px rgba(30, 60, 114, 0.3);
        }

        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
            overflow-y: auto;
            contain: content; 
            flex-direction: column;
        }

        .modal-content {
            background-color: white;
            margin: 50px auto;
            padding: 0;
            border-radius: 15px;
            max-width: 900px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            animation: modalSlideIn 0.3s ease;
        }

        @keyframes modalSlideIn {
            from {
                opacity: 0;
                transform: translateY(-50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .modal-header {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            color: white;
            padding: 20px 30px;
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
            background: none;
            border: none;
            color: white;
            font-size: 32px;
            cursor: pointer;
            transition: transform 0.2s;
        }

        .close-btn:hover {
            transform: scale(1.2);
        }

        .modal-body {
            padding: 30px;
        }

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
            font-size: 14px;
            transition: border-color 0.3s;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            outline: none;
            border-color: #1e3c72;
        }

        .form-group textarea {
            min-height: 100px;
            resize: vertical;
        }

        .search-container {
            margin-bottom: 30px;
        }

        .search-box {
            display: flex;
            gap: 10px;
        }

        .search-input {
            flex: 1;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
        }

        .search-btn {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            transition: all 0.3s;
        }

        .search-btn:hover {
            transform: scale(1.05);
        }

        .citas-list {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .cita-item {
            background: #f8f9fa;
            border-left: 4px solid #1e3c72;
            padding: 20px;
            border-radius: 8px;
            display: grid;
            grid-template-columns: 2fr 1fr 1fr;
            gap: 15px;
            align-items: center;
        }

        .cita-info h4 {
            color: #1e3c72;
            margin-bottom: 8px;
        }

        .cita-info p {
            color: #666;
            font-size: 14px;
            margin: 4px 0;
        }

        .badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: bold;
        }

        .badge-activa {
            background: #dcfce7;
            color: #166534;
        }

        .badge-atendida {
            background: #dbeafe;
            color: #1e40af;
        }

        .badge-con-reporte {
            background: #fef3c7;
            color: #92400e;
        }

        .cita-actions {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .btn-small {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 13px;
            transition: all 0.2s;
        }

        .btn-primary {
            background: #1e3c72;
            color: white;
        }

        .btn-primary:hover {
            background: #2a5298;
        }

        .btn-success {
            background: #166534;
            color: white;
        }

        .btn-success:hover {
            background: #15803d;
        }

        .btn-info {
            background: #0369a1;
            color: white;
        }

        .btn-info:hover {
            background: #0284c7;
        }

        @media (max-width: 768px) {
            .cards-container {
                grid-template-columns: 1fr;
            }

            .cita-item {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

<div class="header">
    <h1>Dashboard Médico</h1>
    <div class="user-section">
        <div class="user-info">
            <div class="user-name" id="userName" onclick="toggleMenu()"><%= nombreCompleto %> ▼</div>
            <span class="user-role">Médico</span>
        </div>
        
        <div id="profileMenu" class="profile-menu">
            <div class="menu-item" onclick="verPerfil()">Ver Perfil</div>            
            <div class="menu-item" onclick="cerrarSesion()">Cerrar Sesión</div>
        </div>
    </div>
</div>

<div class="cards-container">
    <div class="card" onclick="mostrarModalHistorial()">
        <div class="card-icon">
            <img src="interfazes/5.jpg" class="img-icon" alt="Historial">
        </div>
        <h2>Ver Historial de Pacientes</h2>
        <p>Busca pacientes por nombre o cédula y consulta su historial médico completo</p>
        <button class="card-btn">Ver Historial</button>
    </div>

    <div class="card" onclick="mostrarModalPDFManual()">
        <div class="card-icon">
            <img src="interfazes/6.jpg" class="img-icon" alt="Reporte">
        </div>
        <h2>Generar Reporte PDF</h2>
        <p>Crea reportes médicos y descárgalos en formato PDF rápidamente los cuales se pueden imprimir</p>
        <button class="card-btn">Generar Reporte</button>
    </div>
</div>
    <div id="modalPerfil" class="modal">
    <div class="modal-content" style="max-width: 500px;"> <div class="modal-header">
            <h2> Perfil </h2>
            <button class="close-btn" onclick="cerrarModal('modalPerfil')">&times;</button>
        </div>
        
        <div class="modal-body">
            <div style="text-align: center; margin-bottom: 30px;">
                <div id="perfilInicial" style="width: 100px; height: 100px; background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%); border-radius: 50%; display: inline-flex; align-items: center; justify-content: center; font-size: 48px; color: white; font-weight: bold; margin: 0 auto; box-shadow: 0 4px 10px rgba(0,0,0,0.2);">
                    ?
                </div>
                <h3 id="perfilNombreCompleto" style="margin-top: 15px; color: #1e3c72; font-size: 26px;">Cargando...</h3>
                <span class="user-role" id="perfilRol" style="font-size: 14px; padding: 5px 15px;">MÉDICO</span>
            </div>

            <div style="background: #f8f9fa; border-radius: 12px; padding: 10px;">
                <div style="padding: 15px; border-bottom: 1px solid #eee; display: flex; justify-content: space-between;">
                    <strong style="color: #666;">Cédula:</strong>
                    <span id="perfilCedula" style="color: #333;">---</span>
                </div>
                <div style="padding: 15px; border-bottom: 1px solid #eee; display: flex; justify-content: space-between;">
                    <strong style="color: #666;">Correo:</strong>
                    <span id="perfilCorreo" style="color: #333;">---</span>
                </div>
                <div style="padding: 15px; border-bottom: 1px solid #eee; display: flex; justify-content: space-between;">
                    <strong style="color: #666;">Teléfono:</strong>
                    <span id="perfilTelefono" style="color: #333;">---</span>
                </div>
                <div style="padding: 15px; display: flex; justify-content: space-between;">
                    <strong style="color: #666;">Edad:</strong>
                    <span id="perfilEdad" style="color: #333;">---</span>
                </div>
            </div>

            <button onclick="cerrarModal('modalPerfil')" class="card-btn">
                Entendido
            </button>
        </div>
    </div>
</div>

<div id="modalPDFManual" class="modal">
    <div class="modal-content" style="max-width: 700px;">
        <div class="modal-header">
            <h2>Generar Documento PDF (Manual)</h2>
            <button class="close-btn" onclick="cerrarModal('modalPDFManual')">&times;</button>
        </div>
        <div class="modal-body">
            <p style="color: #666; margin-bottom: 20px; font-size: 14px;">
                Nota: Este formulario es solo para generar el documento impreso. Los datos no se guardan en el sistema.
            </p>
            <form id="formPDFManual">
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                    <div class="form-group">
                        <label>Nombre del Paciente *</label>
                        <input type="text" id="pdfNombre" required placeholder="Ej: Juan Pérez">
                    </div>
                    <div class="form-group">
                        <label>Edad del Paciente:</label>
                        <input type="text" id="pdfEdad" placeholder="Ej: 25 años" class="form-control">
                    </div>
                    <div class="form-group">
                        <label>Cédula/Documento *</label>
                        <input type="text" id="pdfCedula" required placeholder="123456789">
                    </div>
                    <div class="form-group">
                        <label>Fecha de la Cita *</label>
                        <input type="date" id="pdfFecha" required>
                    </div>
                    <div class="form-group">
                        <label>Hora de la Cita:</label>
                        <input type="time" id="pdfHora" class="form-control">
                    </div>
                </div>
                <div class="form-group">
                    <label>Diagnóstico</label>
                    <textarea id="pdfDiagnostico" placeholder="Descripción médica..."></textarea>
                </div>
                <div class="form-group">
                    <label>Tratamiento</label>
                    <textarea id="pdfTratamiento" placeholder="Tratamiento indicado..."></textarea>
                </div>
                <div class="form-group">
                    <label>Observaciones</label>
                    <textarea id="pdfObservaciones" placeholder="Notas adicionales..."></textarea>
                </div>
                <button type="submit" class="card-btn" style="width: 100%; background: #1e3c72;">
                    Descargar Reporte PDF
                </button>
            </form>
        </div>
    </div>
</div>

<div id="modalHistorial" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h2>Historial de Pacientes</h2>
            <button class="close-btn" onclick="cerrarModal('modalHistorial')">&times;</button>
        </div>
        <div class="modal-body">
            <div class="search-container">
                <div class="search-box">
                    <input type="text" id="inputBusquedaPaciente" class="search-input" placeholder="Buscar por nombre o cédula del paciente...">
                    <button class="search-btn" onclick="buscarPaciente()">Buscar</button>
                </div>
            </div>
            <div id="infoPaciente" style="display: none; background: #e3f2fd; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
                <h3 style="color: #1e3c72; margin-bottom: 10px;">Paciente Encontrado</h3>
                <p><strong>Nombre:</strong> <span id="pacienteNombre"></span></p>
                <p><strong>Cédula:</strong> <span id="pacienteCedula"></span></p>
                <p><strong>Edad:</strong> <span id="pacienteEdad"></span></p>
            </div>
            <div id="listaCitasPaciente" class="citas-list"></div>
        </div>
    </div>
</div>

<div id="modalReporte" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h2 id="tituloReporte">Crear Reporte Médico</h2>
            <button class="close-btn" onclick="cerrarModal('modalReporte')">&times;</button>
        </div>
        <div class="modal-body">
            <form id="formReporte" onsubmit="guardarReporte(event)">
                <input type="hidden" id="reporteIdCita">
                <input type="hidden" id="reporteId">
                <div style="background: #f8f9fa; padding: 15px; border-radius: 8px; margin-bottom: 20px;">
                    <h4 style="color: #1e3c72; margin-bottom: 10px;">Información de la Cita</h4>
                    <p id="reporteCitaInfo"></p>
                </div>
                <div class="form-group">
                    <label>Diagnóstico *</label>
                    <textarea id="reporteDiagnostico" required placeholder="Descripción del diagnóstico médico..."></textarea>
                </div>
                <div class="form-group">
                    <label>Tratamiento</label>
                    <textarea id="reporteTratamiento" placeholder="Tratamiento indicado al paciente..."></textarea>
                </div>
                <div class="form-group">
                    <label>Observaciones</label>
                    <textarea id="reporteObservaciones" placeholder="Observaciones adicionales..."></textarea>
                </div>
                <div style="display: flex; gap: 10px;">
                    <button type="submit" class="card-btn">Guardar Reporte</button>
                    <button type="button" class="card-btn" style="background: #166534;" onclick="guardarYDescargar(event)">💾 Guardar y Descargar PDF</button>
                </div>
            </form>
        </div>
    </div>
</div>



<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js">crossorigin="anonymous"></script>

<script>
    // ID del médico actual
    const idMedicoActual = '<%= userId %>';
    
    // Datos del paciente actual en búsqueda
    let pacienteActual = null;

    // Función para mostra o ocultar menu
    function toggleMenu() {
        const menu = document.getElementById('profileMenu');
        if(menu) menu.classList.toggle('active');
    }

    function mostrarModalPDFManual() {
        const modal = document.getElementById('modalPDFManual');
        if (modal) {
            modal.style.display = 'block';
        } else {
            console.error("No se encontró el modal con ID: modalPDFManual");
        }
    }

    function mostrarModalHistorial() {
        const modalHistorial = document.getElementById('modalHistorial');
        if(modalHistorial) modalHistorial.style.display = 'block';
        const input = document.getElementById('inputBusquedaPaciente');
        if(input) input.focus(); 
    }

    function cerrarModal(id) {
        document.getElementById(id).style.display = 'none';
    }
   
    function mostrarModalReporte() {
        alert('Esta función genera reportes PDF filtrados. Por favor, usa "Ver Historial" para crear reportes de citas específicas.');
    }

    async function buscarPaciente() {
        const cedulaInput = document.getElementById('inputBusquedaPaciente');
        const cedula = cedulaInput.value.trim();

        if (!cedula) {
            alert('Por favor, ingrese un número de cédula.');
            return;
        }

        const url = "/GestionUsuariosWeb/api/citas/buscar/" + cedula;

        try {
            const response = await fetch(url);
            const result = await response.json();

            if (result.success && result.data && result.data.length > 0) {
                const cita = result.data[0];
                pacienteActual = result.data;
                document.getElementById('infoPaciente').style.display = 'block';
                document.getElementById('pacienteNombre').innerText = 
                    (cita.nombre || "N/A") + " " + (cita.apellido || "");
                document.getElementById('pacienteCedula').innerText = 
                    cita.numeroDocumento || "No asignada";

                document.getElementById('pacienteEdad').innerText = 
                    (cita.edad ? cita.edad : "N/A") + " años";

                mostrarCitasPaciente(result.data);

            } else {
                alert('No se encontraron registros para la cédula: ' + cedula);
                document.getElementById('infoPaciente').style.display = 'none';
            }
        } catch (error) {
            console.error('Error en la búsqueda:', error);
            alert('Error al conectar con el servidor.');
        }
    }

    async function mostrarCitasPaciente(citas) {
        var container = document.getElementById('listaCitasPaciente');
        var html = '<h3 style="color: #1e3c72; margin-bottom: 20px;">Historial de Citas</h3>';

        for (var i = 0; i < citas.length; i++) {
            var cita = citas[i];        
            var horaCita = cita.hora || "No registrada";
            var motivoCita = (cita.motivo || "Consulta General").replace(/'/g, "\\'"); 

            html += '<div class="cita-item" style="border: 1px solid #ddd; padding: 15px; border-radius: 8px; margin-bottom: 15px;">' +
                    '<div class="cita-info">' +
                        '<h4>Cita #' + cita.idCita + '</h4>' +
                        '<p><strong>Fecha:</strong> ' + cita.fecha + ' - ' + horaCita + '</p>' + 
                        '<p><strong>Motivo:</strong> ' + motivoCita + '</p>' +
                        '<p><span class="badge">' + (cita.estado || 'Pendiente') + '</span></p>' +
                    '</div>' +
                    '<div class="cita-actions" style="margin-top: 10px;">';

            if (cita.estado === 'Activa') {
                html += '<button class="btn-small btn-primary" onclick="abrirFormularioReporte(' + 
                        cita.idCita + ', \'' + cita.fecha + '\', \'' + motivoCita + '\', false)">Crear Reporte</button> ' +

                        '<button class="btn-small btn-success" style="background-color: #28a745; color: white;" onclick="marcarComoAtendida(' + 
                        cita.idCita + ')">Marcar Atendida</button>';
            }

            html += '    </div>' +
                    '</div>';
        }
        container.innerHTML = html;
    }

    function abrirFormularioReporte(idCita, fecha, motivo, esEdicion) {
        document.getElementById('reporteIdCita').value = idCita;
        document.getElementById('tituloReporte').textContent = 
            esEdicion ? '✏️ Editar Reporte Médico' : 'Crear Reporte Médico';

        document.getElementById('reporteCitaInfo').innerHTML = 
            '<strong>Cita #' + idCita + '</strong> - ' + fecha + ' - ' + motivo;

        document.getElementById('reporteDiagnostico').value = '';
        document.getElementById('reporteTratamiento').value = '';
        document.getElementById('reporteObservaciones').value = '';
        document.getElementById('reporteId').value = '';

        document.getElementById('modalReporte').style.display = 'block';
    }

    async function verReporte(idReporte, idCita, fecha, motivo) {
        try {
            const response = await fetch("/GestionUsuariosWeb/api/reportes/" + idReporte);
            const result = await response.json();

            if (result.success && result.data) {
                const reporte = result.data;

                document.getElementById('reporteId').value = reporte.idReporte;
                document.getElementById('reporteIdCita').value = reporte.idCita;
                document.getElementById('tituloReporte').textContent = '✏️ Editar Reporte Médico';
                document.getElementById('reporteCitaInfo').innerHTML = 
                    '<strong>Cita #' + idCita + '</strong> - ' + fecha + ' - ' + motivo;

                document.getElementById('reporteDiagnostico').value = reporte.diagnostico || '';
                document.getElementById('reporteTratamiento').value = reporte.tratamiento || '';
                document.getElementById('reporteObservaciones').value = reporte.observaciones || '';

                document.getElementById('modalReporte').style.display = 'block';
            }
        } catch (error) {
            console.error('Error al cargar reporte:', error);
            alert('Error al cargar el reporte');
        }
    }
   
    async function guardarReporte(e) {
        e.preventDefault();

        const idReporte = document.getElementById('reporteId').value;
        const idCita = document.getElementById('reporteIdCita').value;
        const diagnostico = document.getElementById('reporteDiagnostico').value;
        const tratamiento = document.getElementById('reporteTratamiento').value;
        const observaciones = document.getElementById('reporteObservaciones').value;

        const reporte = {
            idCita: parseInt(idCita),
            diagnostico: diagnostico,
            tratamiento: tratamiento,
            observaciones: observaciones
        };

        try {
            let response;
            if (idReporte) {
                reporte.idReporte = parseInt(idReporte);
                response = await fetch("/GestionUsuariosWeb/api/reportes/" + idReporte, {
                    method: 'PUT',
                    headers: {'Content-Type': 'application/json'},
                    body: JSON.stringify(reporte)
                });
            } else {
                response = await fetch('/GestionUsuariosWeb/api/reportes', {
                    method: 'POST',
                    headers: {'Content-Type': 'application/json'},
                    body: JSON.stringify(reporte)
                });
            }

            const result = await response.json();

            if (result.success) {
                alert('Reporte guardado exitosamente');
                cerrarModal('modalReporte');
                if (pacienteActual) buscarPaciente();
            } else {
                alert('Error: ' + (result.error || 'No se pudo guardar el reporte'));
            }
        } catch (error) {
            console.error('Error:', error);
            alert('Error de conexión');
        }
    }

    async function guardarYDescargar(e) {
        if (e) e.preventDefault();

        const idCita = document.getElementById('reporteIdCita').value;
        const idReporteExistente = document.getElementById('reporteId').value;

        const datosFormulario = {
            diagnostico: document.getElementById('reporteDiagnostico').value,
            tratamiento: document.getElementById('reporteTratamiento').value,
            observaciones: document.getElementById('reporteObservaciones').value
        };

        const reporte = {
            idCita: parseInt(idCita),
            ...datosFormulario
        };

        try {
            let response;
            if (idReporteExistente && idReporteExistente !== "") {
                reporte.idReporte = parseInt(idReporteExistente);
                response = await fetch("/GestionUsuariosWeb/api/reportes/" + idReporteExistente, {
                    method: 'PUT',
                    headers: {'Content-Type': 'application/json'},
                    body: JSON.stringify(reporte)
                });
            } else {
                response = await fetch('/GestionUsuariosWeb/api/reportes', {
                    method: 'POST',
                    headers: {'Content-Type': 'application/json'},
                    body: JSON.stringify(reporte)
                });
            }

            if (response.ok || response.status === 409) {
                const citaInfoRaw = document.getElementById('reporteCitaInfo').innerText;
                const partesInfo = citaInfoRaw.split(' - ');

                const citaParaPDF = {
                    nombre: document.getElementById('pacienteNombre').innerText || "No indicado",
                    numeroDocumento: document.getElementById('pacienteCedula').innerText || "---",
                    fecha: partesInfo[1] || new Date().toLocaleDateString(),
                    hora: "Atendida",
                    edad: document.getElementById('pacienteEdad').innerText || "---",
                    motivo: partesInfo[2] || "Consulta Médica"
                };

                generarPDFPro(citaParaPDF, datosFormulario);
                cerrarModal('modalReporte');
                if (typeof buscarPaciente === 'function') buscarPaciente(); 

            } else {
                const result = await response.json();
                alert('Error: ' + (result.error || 'No se pudo procesar el reporte'));
            }
        } catch (error) {
            console.error('Error en proceso:', error);
            alert('Error de conexión');
        }
    }

    async function marcarComoAtendida(idCita) {
        if (!idCita) return;
        if (!confirm('¿Marcar esta cita como atendida?')) return;

        try {
            const url = "/GestionUsuariosWeb/api/citas/" + idCita + "/atender";
            const response = await fetch(url, { method: 'PUT' });

            if (response.ok) {
                alert('Cita marcada como atendida');
                buscarPaciente(); 
            }
        } catch (error) {
            console.error('Error:', error);
        }
    }
    
    async function verPerfil() {
        const menu = document.querySelector('.profile-menu');
        if(menu) menu.classList.remove('active');

        const userId = "<%= userId %>"; 

        if (!userId || userId === 'null' || userId === '') {
            alert('Error: Sesión no válida');
            return;
        }

        try {
            const response = await fetch("/GestionUsuariosWeb/api/usuarios/" + userId);
            const result = await response.json();

            if (result.success && result.data) {
                const user = result.data;

                // Inyectar datos en el modal
                document.getElementById('perfilNombreCompleto').textContent = user.nombre + " " + user.apellido;
                document.getElementById('perfilCorreo').textContent = user.correo;
                document.getElementById('perfilCedula').textContent = user.cedula;
                document.getElementById('perfilTelefono').textContent = user.telefono || 'No registrado';
                document.getElementById('perfilEdad').textContent = user.edad + " años";
                const inicial = user.nombre ? user.nombre.charAt(0).toUpperCase() : 'M';
                document.getElementById('perfilInicial').textContent = inicial;
                document.getElementById('modalPerfil').style.display = 'block';
            }
        } catch (error) {
            console.error('Error al cargar perfil:', error);
        }
    }
    
    function cerrarModalPerfil() {
    document.getElementById('modalPerfil').style.display = 'none';
}

    function cerrarSesion() {
        if(confirm('¿Cerrar sesión?')) window.location.href = 'login.jsp';
    }

    document.addEventListener('DOMContentLoaded', function() {
        const formManual = document.getElementById('formPDFManual');
        if (formManual) {
            formManual.addEventListener('submit', function(e) {
                e.preventDefault(); 
                const citaSimulada = {
                    nombre: document.getElementById('pdfNombre').value,
                    numeroDocumento: document.getElementById('pdfCedula').value,
                    fecha: document.getElementById('pdfFecha').value,
                    hora: document.getElementById('pdfHora').value || "No indicada",
                    edad: document.getElementById('pdfEdad').value || "N/A",
                     
                };
                const datosNuevos = {
                    diagnostico: document.getElementById('pdfDiagnostico').value,
                    tratamiento: document.getElementById('pdfTratamiento').value,
                    observaciones: document.getElementById('pdfObservaciones').value
                };
                generarPDFPro(citaSimulada, datosNuevos);
                cerrarModal('modalPDFManual');
                formManual.reset();
            });
        }
    });
    
    // FUNCIÓN PDF FINAL SANEADA
    async function generarPDFPro(cita, datosReporte) {
        const { jsPDF } = window.jspdf;
        const doc = new jsPDF();

        const limpiar = (valor) => {
            if (!valor || valor === 'false' || valor === false || valor === 'undefined') return "---";
            return valor;
        };

        // Encabezado
        doc.setFillColor(30, 60, 114);
        doc.rect(0, 0, 210, 40, 'F');
        doc.setTextColor(255, 255, 255);
        doc.setFontSize(22);
        doc.text("REPORTE MÉDICO", 105, 25, { align: 'center' });

        // Paciente
        doc.setTextColor(0, 0, 0);
        doc.setFontSize(12);
        doc.setFont("helvetica", "bold");
        doc.text("INFORMACIÓN DEL PACIENTE", 20, 55);
        doc.setFont("helvetica", "normal");
        
        const nombreFull = (limpiar(cita.nombre) + " " + (cita.apellido || "")).trim();
        doc.text("Paciente: " + nombreFull, 20, 65);
        doc.text("Documento: " + limpiar(cita.numeroDocumento), 20, 72);
        doc.text("Edad: " + limpiar(cita.edad), 20, 79);

        // Cita
        doc.setFont("helvetica", "bold");
        doc.text("DATOS DE LA CITA", 120, 55);
        doc.setFont("helvetica", "normal");
        doc.text("Fecha: " + limpiar(cita.fecha), 120, 65);
        doc.text("Hora: " + limpiar(cita.hora), 120, 72);
        doc.text("Motivo: " + limpiar(cita.motivo), 120, 79);

        // Secciones
        const secciones = [
            { titulo: "DIAGNÓSTICO MÉDICO", texto: datosReporte.diagnostico, y: 100 },
            { titulo: "TRATAMIENTO PRESCRITO", texto: datosReporte.tratamiento, y: 140 },
            { titulo: "OBSERVACIONES ADICIONALES", texto: datosReporte.observaciones, y: 180 }
        ];

        secciones.forEach(sec => {
            doc.setFont("helvetica", "bold");
            doc.text(sec.titulo, 20, sec.y);
            doc.setFont("helvetica", "normal");
            const textoLimpio = limpiar(sec.texto);
            const wrap = doc.splitTextToSize(textoLimpio, 170);
            doc.text(wrap, 20, sec.y + 10);
        });

        doc.save("Reporte_" + nombreFull + ".pdf");
    }
    window.onclick = function(event) {
        if (event.target.classList.contains('modal')) {
            event.target.style.display = 'none';
        }
        const menu = document.getElementById('profileMenu');
        if (menu && !event.target.closest('.user-section') && menu.classList.contains('active')) {
            menu.classList.remove('active');
        }
    };
</script>

</body>
</html>