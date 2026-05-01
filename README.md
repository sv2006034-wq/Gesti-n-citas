# 🏥 Sistema de Gestión de Citas Médicas

Sistema web para la administración de citas médicas, pacientes y reportes clínicos desarrollado con Java y JAX-RS.

![Java](https://img.shields.io/badge/Java-17-007396?style=for-the-badge&logo=java&logoColor=white)
![JAX-RS](https://img.shields.io/badge/JAX--RS-2.1-4B8BBE?style=for-the-badge)
![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Tomcat](https://img.shields.io/badge/Tomcat-9.0-F8DC75?style=for-the-badge&logo=apache-tomcat&logoColor=black)

---

## 📋 Tabla de Contenidos

- [Descripción](#-descripción)
- [Características](#-características)
- [Tecnologías Utilizadas](#-tecnologías-utilizadas)
- [Requisitos Previos](#-requisitos-previos)
- [Instalación](#-instalación)
- [Uso](#-uso)
- [Estructura del Proyecto](#-estructura-del-proyecto)
- [API Endpoints](#-api-endpoints)
- [Capturas de Pantalla](#-capturas-de-pantalla)
- [Contribución](#-contribución)
- [Licencia](#-licencia)
- [Autor](#-autor)

---

## 📖 Descripción

Sistema integral de gestión hospitalaria que permite la administración de citas médicas, usuarios y reportes clínicos. Desarrollado como proyecto final del programa ADSI (Análisis y Desarrollo de Sistemas de Información) del SENA.

### Funcionalidades principales:

- ✅ Gestión de usuarios (Administradores, Médicos, Pacientes)
- ✅ Agendamiento y modificación de citas médicas
- ✅ Generación de reportes médicos en PDF
- ✅ Sistema de autenticación y recuperación de contraseña
- ✅ Dashboards diferenciados por roles
- ✅ API REST completa

---

## ✨ Características

### 👨‍💼 Panel de Administrador
- CRUD completo de usuarios
- Asignación de roles y especialidades
- Estadísticas del sistema
- Gestión de permisos

### 👨‍⚕️ Panel de Médico
- Búsqueda de pacientes
- Visualización de historial médico
- Creación y edición de reportes clínicos
- Generación de PDF de reportes
- Marcado de citas como atendidas

### 👤 Panel de Paciente
- Agendamiento de citas
- Modificación y cancelación de citas
- Consulta de historial médico
- Edición de perfil personal
- Cambio de contraseña

---

## 🛠️ Tecnologías Utilizadas

### Backend
- **Java 17** - Lenguaje de programación
- **JAX-RS (Jersey 2.35)** - Framework para API REST
- **Servlet API** - Gestión de sesiones y autenticación
- **JDBC** - Conexión con base de datos
- **MySQL Connector/J 9.5** - Driver de MySQL
- **Gson 2.8.9** - Serialización JSON

### Frontend
- **JSP (JavaServer Pages)** - Motor de templates
- **JavaScript ES6+** - Interactividad del cliente
- **CSS3** - Estilos y diseño responsivo
- **jsPDF 2.5.1** - Generación de PDF

### Servidor
- **Apache Tomcat 9.0** - Servidor de aplicaciones
- **MySQL 8.0** - Sistema de base de datos
- **XAMPP** - Entorno de desarrollo

---

## 📦 Requisitos Previos
*   **Java JDK 17** o superior.
*   **Apache Tomcat 9.0** o superior.
*   **Servidor MySQL** (XAMPP recomendado).

---

## 🚀 Instalación y Despliegue

### 1. Base de Datos
*   Importa el archivo localizado en `citas_medicas.sql` en tu servidor MySQL local.
*   Verifica que los datos de conexión (usuario y contraseña) en la clase `Conexion.java` coincidan con tu configuración local.

### 2. Despliegue con NetBeans (Recomendado)
*   `File` > `Open Project` > Selecciona la carpeta del proyecto.
*   Haz clic derecho sobre el proyecto > `Clean and Build`.
*   Haz clic derecho > `Run`.

### 3. Despliegue Manual (Sin NetBeans)
*   **Librerías:** Todas las librerías necesarias (.jar) se encuentran incluidas en la ruta `web/WEB-INF/lib`.
*   **Archivo WAR:** Puedes generar el archivo `.war` y copiarlo directamente en la carpeta `webapps` de tu instalación de Tomcat.
*   Inicia el servidor y accede a: `http://localhost:8080/GestionUsuariosWeb/`.

---

## 🏗️ Estructura del Proyecto
*   `src/java/`: Contiene los paquetes de lógica (API, DAO, Modelo).
*   `web/`: Contiene los archivos JSP, CSS y JavaScript.
*   `web/WEB-INF/lib/`: **Contiene todas las dependencias necesarias (.jar)** para que el proyecto funcione de manera autónoma.
*   `db/`: Contiene el script SQL para la creación de la base de datos.

---

## API Endpoints (REST)
*   `GET /api/usuarios`: Listado de usuarios.
*   `POST /api/citas`: Creación de nuevas citas.
*   `PUT /api/usuarios/{id}`: Actualización de perfiles.
*   `DELETE /api/citas/{id}`: Cancelación de citas.

---
