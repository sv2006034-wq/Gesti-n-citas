<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="/GestionUsuariosWeb/interfazes/favicon.png.png?v=2">
    <title>Inicio de Sesión - Sistema Hospital</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: "Montserrat", sans-serif;
            background: linear-gradient(150deg, #0c3483, #87ceeb);
            height: 100vh;
        }

        .formulario {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 400px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.2);
        }

        .formulario h1 {
            text-align: center;
            padding: 20px 0;
            margin: 0;
            border-bottom: 1px solid silver;
        }

        .formulario form {
            padding: 0 40px 30px 40px;
            box-sizing: border-box;
        }

        .email, .password {
            position: relative;
            border-bottom: 2px solid lightblue;
            margin: 30px 0;
        }

        .email input,
        .password input {
            width: 100%;
            padding: 0 5px;
            height: 40px;
            font-size: 16px;
            border: none;
            background: none;
            outline: none;
            color: black;
        }

        .email label,
        .password label {
            position: absolute;
            top: 45%;
            left: 5px;
            color: black;
            transform: translateY(-50%);
            font-size: 16px;
            pointer-events: none;
            transition: 0.3s;
        }

        .email input:focus ~ label,
        .password input:focus ~ label,
        .email input:valid ~ label,
        .password input:valid ~ label {
            top: -5px;
            color: #6c3483;
            font-size: 14px;
        }

        .recorder {
            margin: -5px 0 20px 5px;
            color: blue;
            cursor: pointer;
        }

        .recorder:hover {
            text-decoration: underline;
        }

        input[type="submit"] {
            width: 100%;
            height: 50px;
            border: 1px solid;
            background: #6c3483;
            border-radius: 25px;
            font-size: 18px;
            color: white;
            cursor: pointer;
            outline: none;
        }

        input[type="submit"]:hover {
            border-color: purple;
            transition: 0.5s;
        }

        .registrarse {
            margin: 30px 0 0 0;
            text-align: center;
            font-size: 16px;
            color: seagreen;
        }

        .registrarse a {
            color: blue;
            text-decoration: none;
        }

        .registrarse a:hover {
            text-decoration: underline;
        }

        .login-background {
            margin: 0;
            padding: 0;
            height: 100vh;
            width: 100%;
            background: linear-gradient(150deg, #0c3483, #87ceeb);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .error-message {
            background-color: #ffebee;
            color: #c62828;
            padding: 12px;
            border-radius: 5px;
            margin: 15px 0;
            text-align: center;
            border: 1px solid #ef5350;
            display: none;
        }
    </style>
</head>
<body>
    <div class="login-background">
        <div class="formulario">
            <h1>Inicio de sesión</h1>
            <form id="loginForm">
                
                <div id="mensajeError" class="error-message"></div>
                
                <div class="email">
                    <input type="email" name="correo" id="correo" required />
                    <label for="correo">Correo electrónico</label>
                </div>

                <div class="password">
                <input type="password" name="contrasena" id="contrasena" required />
                <label for="contrasena">Contraseña</label>
                </div>
                <div class="recorder" style="margin: 15px 0; text-align: center;">
                    <a href="recuperar-password.jsp" style="color: rgb(30, 60, 114); text-decoration: none; font-size: 14px;">
                        ¿Olvidaste tu contraseña?
                    </a>
                </div>  
                <input type="submit" value="Iniciar" />

                <div class="registrarse">
                    ¿No tienes cuenta? <a href="registro.jsp">Registrarse</a>
                </div>
            </form>
        </div>
    </div>
 
<script>
    document.getElementById('loginForm').addEventListener('submit', async function(e) {
        e.preventDefault(); 

        const mensajeDiv = document.getElementById('mensajeError');
        const correo = document.getElementById('correo').value;
        const contrasena = document.getElementById('contrasena').value;

        try {
            // 1. Petición al API
            const response = await fetch('/GestionUsuariosWeb/api/auth/login', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ correo, contrasena })
            });

            const result = await response.json();

            if (result.success && result.data) {
                const userData = result.data;
                
                const form = document.createElement('form');
                form.method = 'POST';
                form.action = 'LoginServlet'; 

                let rolTexto = "paciente";
                if (userData.idRol === 3) rolTexto = "admin";
                if (userData.idRol === 2) rolTexto = "medico";

                const fields = {
                    'idUsuario': userData.idUsuario,
                    'nombre': userData.nombre,
                    'apellido': userData.apellido,
                    'correo': userData.correo,
                    'idRol': userData.idRol,
                    'nombreRol': rolTexto 
                };
                
                for (let key in fields) {
                    const input = document.createElement('input');
                    input.type = 'hidden';
                    input.name = key;
                    input.value = fields[key] || ""; 
                    form.appendChild(input);
                }
                
                document.body.appendChild(form);
                console.log("Enviando al servlet...");
                form.submit(); 
                
            } else {
                mensajeDiv.textContent = result.error || "Credenciales incorrectas";
                mensajeDiv.style.display = 'block';
            }
        } catch (error) {
            console.error("Error:", error);
            mensajeDiv.textContent = "Error de conexión";
            mensajeDiv.style.display = 'block';
        }
    });
</script>
</body>
</html>