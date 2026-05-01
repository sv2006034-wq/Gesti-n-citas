<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="/GestionUsuariosWeb/interfazes/favicon.png.png?v=2">
    <title>Recuperar Contraseña - Hospital</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            max-width: 450px;
            width: 100%;
            padding: 40px;
        }

        h1 {
            color: #667eea;
            text-align: center;
            margin-bottom: 10px;
            font-size: 28px;
        }

        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
            font-size: 14px;
        }

        .step {
            display: none;
        }

        .step.active {
            display: block;
            animation: fadeIn 0.3s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 600;
            font-size: 14px;
        }

        .form-group input {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 15px;
            transition: border-color 0.3s;
        }

        .form-group input:focus {
            outline: none;
            border-color: #667eea;
        }

        .btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }

        .btn:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .btn-secondary {
            background: #6c757d;
            margin-top: 10px;
        }

        .btn-secondary:hover {
            background: #5a6268;
            box-shadow: 0 8px 20px rgba(108, 117, 125, 0.4);
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #667eea;
            text-decoration: none;
            font-size: 14px;
            transition: color 0.2s;
        }

        .back-link:hover {
            color: #764ba2;
            text-decoration: underline;
        }

        .mensaje {
            padding: 12px 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: none;
            font-size: 14px;
            animation: slideDown 0.3s ease;
        }

        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .mensaje.error {
            background: #fee;
            border: 1px solid #fcc;
            color: #c00;
        }

        .mensaje.success {
            background: #efe;
            border: 1px solid #cfc;
            color: #060;
        }

        .info-box {
            background: #f0f4ff;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #667eea;
        }

        .info-box p {
            margin: 0;
            color: #333;
            font-size: 14px;
        }

        .info-box strong {
            color: #667eea;
        }

        .progress-steps {
            display: flex;
            justify-content: space-between;
            margin-bottom: 30px;
            padding: 0 20px;
        }

        .progress-step {
            flex: 1;
            text-align: center;
            position: relative;
        }

        .progress-step::before {
            content: '';
            position: absolute;
            top: 15px;
            left: 50%;
            width: 100%;
            height: 2px;
            background: #e0e0e0;
            z-index: -1;
        }

        .progress-step:last-child::before {
            display: none;
        }

        .progress-circle {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background: #e0e0e0;
            color: #999;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 14px;
            margin-bottom: 5px;
        }

        .progress-step.active .progress-circle {
            background: #667eea;
            color: white;
        }

        .progress-step.completed .progress-circle {
            background: #28a745;
            color: white;
        }

        .progress-label {
            font-size: 11px;
            color: #666;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Recuperar Contraseña</h1>
    <p class="subtitle">Verifica tu identidad para restablecer tu contraseña</p>

    <!-- Indicador de progreso -->
    <div class="progress-steps">
        <div class="progress-step active" id="progressStep1">
            <div class="progress-circle">1</div>
            <div class="progress-label">Cédula</div>
        </div>
        <div class="progress-step" id="progressStep2">
            <div class="progress-circle">2</div>
            <div class="progress-label">Edad</div>
        </div>
        <div class="progress-step" id="progressStep3">
            <div class="progress-circle">3</div>
            <div class="progress-label">Nueva Clave</div>
        </div>
    </div>

    <div id="mensaje" class="mensaje"></div>

    <!-- Ingresar cedula -->
    <div id="step1" class="step active">
        <div class="form-group">
            <label>Número de Cédula *</label>
            <input type="text" id="cedula" placeholder="Ingresa tu cédula" required autofocus>
        </div>
        <button class="btn" onclick="verificarCedula()">Continuar →</button>
    </div>

    <!-- verificar la edad -->
    <div id="step2" class="step">
        <div class="info-box">
            <p><strong>Usuario encontrado:</strong></p>
            <p id="nombreUsuario" style="margin-top: 5px;"></p>
        </div>

        <div class="form-group">
            <label>¿Cuál es tu edad? *</label>
            <input type="number" id="edad" placeholder="Ingresa tu edad" min="1" max="120" required>
        </div>

        <button class="btn" onclick="verificarEdad()">Verificar →</button>
        <button class="btn btn-secondary" onclick="volverPaso1()">← Volver</button>
    </div>

    <!--Nueva contraseña -->
    <div id="step3" class="step">
        <div class="info-box">
            <p style="color: #28a745;">✅ <strong>Identidad verificada correctamente</strong></p>
            <p style="margin-top: 5px; font-size: 13px;">Ahora puedes cambiar tu contraseña</p>
        </div>

        <div class="form-group">
            <label>Nueva Contraseña *</label>
            <input type="password" id="nuevaPassword" placeholder="Mínimo 6 caracteres" minlength="6" required>
            <small style="color: #666; font-size: 12px; display: block; margin-top: 5px;">
                Usa al menos 6 caracteres
            </small>
        </div>

        <div class="form-group">
            <label>Confirmar Contraseña *</label>
            <input type="password" id="confirmarPassword" placeholder="Repite la contraseña" minlength="6" required>
        </div>

        <button class="btn" onclick="cambiarPassword()">Cambiar Contraseña</button>
    </div>

    <a href="login.jsp" class="back-link">← Volver al Login</a>
</div>

<script>
    let usuarioActual = null;

    function mostrarMensaje(texto, tipo) {
        const div = document.getElementById('mensaje');
        div.textContent = texto;
        div.className = 'mensaje ' + tipo;
        div.style.display = 'block';
        
        setTimeout(() => {
            div.style.display = 'none';
        }, 5000);
    }

    function actualizarProgreso(paso) {
        for (let i = 1; i <= 3; i++) {
            document.getElementById('progressStep' + i).classList.remove('active', 'completed');
        }
        
        for (let i = 1; i < paso; i++) {
            document.getElementById('progressStep' + i).classList.add('completed');
        }
        
        document.getElementById('progressStep' + paso).classList.add('active');
    }

    function cambiarPaso(pasoActual, pasoSiguiente) {
        document.getElementById('step' + pasoActual).classList.remove('active');
        document.getElementById('step' + pasoSiguiente).classList.add('active');
        actualizarProgreso(pasoSiguiente);
    }

    async function verificarCedula() {
        const cedula = document.getElementById('cedula').value.trim();

        if (!cedula) {
            mostrarMensaje('Por favor ingresa tu cédula', 'error');
            return;
        }

        try {
            console.log(' Buscando usuario con cédula:', cedula);

            const response = await fetch('/GestionUsuariosWeb/api/usuarios/');
            const result = await response.json();

            if (result.success && result.data) {
                usuarioActual = result.data.find(u => u.cedula === cedula);

                if (usuarioActual) {
                    console.log('Usuario encontrado:', usuarioActual);
                    
                    document.getElementById('nombreUsuario').textContent = 
                        usuarioActual.nombre + ' ' + usuarioActual.apellido;
                    cambiarPaso(1, 2);

                    setTimeout(() => {
                        document.getElementById('edad').focus();
                    }, 300);
                } else {
                    console.log(' No se encontró usuario con esa cédula');
                    mostrarMensaje(' No existe un usuario con esa cédula', 'error');
                }
            }
        } catch (error) {
            console.error('Error:', error);
            mostrarMensaje('Error de conexión. Intenta nuevamente.', 'error');
        }
    }

    function verificarEdad() {
        const edadIngresada = parseInt(document.getElementById('edad').value);

        if (!edadIngresada) {
            mostrarMensaje('Por favor ingresa tu edad', 'error');
            return;
        }

        console.log('Edad ingresada:', edadIngresada);
        console.log('Edad en BD:', usuarioActual.edad);

        // Comparar edad
        if (edadIngresada === usuarioActual.edad) {
            console.log(' Edad correcta');
            cambiarPaso(2, 3);
            
            // Enfocar campo de nueva contraseña
            setTimeout(() => {
                document.getElementById('nuevaPassword').focus();
            }, 300);
        } else {
            console.log('Edad incorrecta');
            mostrarMensaje('La edad no coincide con nuestros registros', 'error');
        }
    }

    async function cambiarPassword() {
        const nueva = document.getElementById('nuevaPassword').value;
        const confirmar = document.getElementById('confirmarPassword').value;

        if (!nueva || !confirmar || nueva.length < 6 || nueva !== confirmar) {
            mostrarMensaje('Revisa que las claves coincidan y tengan mínimo 6 caracteres', 'error');
            return;
        }

        try {
            const datosActualizados = {
                idUsuario: parseInt(usuarioActual.idUsuario),
                nombre: usuarioActual.nombre,
                apellido: usuarioActual.apellido,
                cedula: usuarioActual.cedula,
                telefono: usuarioActual.telefono || "", 
                correo: usuarioActual.correo,
                edad: parseInt(usuarioActual.edad),
                idRol: parseInt(usuarioActual.idRol),
                idEspecialidad: parseInt(usuarioActual.idEspecialidad || 0),
                contrasena: nueva 
            };
            const url = window.location.origin + "/GestionUsuariosWeb/api/usuarios/" + usuarioActual.idUsuario;
            console.log('Llamando a:', url);

            const response = await fetch(url, {
                method: 'PUT',
                headers: {
                    'Content-Type': 'application/json',
                    'Accept': 'application/json'
                },
                body: JSON.stringify(datosActualizados)
            });

            if (response.status === 405) {
                throw new Error("El servidor no permite PUT. Revisa la configuración de Jersey.");
            }

            const result = await response.json();

            if (result.success) {
                mostrarMensaje('¡Contraseña cambiada!', 'success');
                setTimeout(() => window.location.href = 'login.jsp', 2000);
            } else {
                mostrarMensaje('Error: ' + (result.error || 'No se pudo actualizar'), 'error');
            }
        } catch (error) {
            console.error('Error detallado:', error);
            mostrarMensaje('Error: ' + error.message, 'error');
        }
    }

    function volverPaso1() {
        cambiarPaso(2, 1);
        document.getElementById('edad').value = '';
        document.getElementById('cedula').focus();
    }

    document.addEventListener('DOMContentLoaded', () => {
        document.getElementById('cedula').addEventListener('keypress', (e) => {
            if (e.key === 'Enter') verificarCedula();
        });
        
        document.getElementById('edad').addEventListener('keypress', (e) => {
            if (e.key === 'Enter') verificarEdad();
        });
        
        document.getElementById('confirmarPassword').addEventListener('keypress', (e) => {
            if (e.key === 'Enter') cambiarPassword();
        });
    });
</script>

</body>
</html>