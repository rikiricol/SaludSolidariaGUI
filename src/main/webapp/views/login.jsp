<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Login - Salud Solidaria</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/styles.css">
        <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/login.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/assets/img/logosalud.png">

   
</head>
<body>

<%-- ORBS DE FONDO --%>
<div class="bg-orbs">
    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>
    <div class="orb orb-3"></div>
</div>

<div class="login-wrap">

    <%-- PANEL IZQUIERDO ─────────────────────────────────────── --%>
    <div class="login-left">
        <div class="brand-area">
            <div class="brand-logo">
                <i class="fa fa-heart-pulse"></i>
            </div>
            <p class="brand-name">Salud<br><span>Solidaria</span></p>
            <p class="brand-desc">
                Gestión médica moderna para clínicas y centros de salud,
                mejorando la atención y organización de tus pacientes.
            </p>
        </div>

        <div class="mini-stats">
            <div class="mini-stat">
                <i class="fa fa-user-injured"></i>
                <span>Padrón de pacientes beneficiarios</span>
            </div>
            <div class="mini-stat">
                <i class="fa fa-calendar-check"></i>
                <span>Agendamiento de citas médicas</span>
            </div>
            <div class="mini-stat">
                <i class="fa fa-hand-holding-heart"></i>
                <span>Control de donaciones y apoyos</span>
            </div>
        </div>
    </div>

    <%-- PANEL DERECHO ──────────────────────────────────────── --%>
    <div class="login-right">
        <div class="login-box">

            <p class="login-box-title">Iniciar Sesión</p>
            <p class="login-box-sub">Ingresa tus credenciales para continuar</p>

            <%-- MENSAJE DE ERROR --%>
            <%
                String error = (String) request.getAttribute("error");
                if (error != null) {
            %>
                <div class="msg-error-custom">
                    <i class="fa fa-circle-xmark"></i>
                    <%= error %>
                </div>
            <%
                }
            %>

            <form action="<%=request.getContextPath()%>/login" method="post">

                <div class="field-group">
                    <label class="field-label">Usuario</label>
                    <div class="field-wrap">
                        <i class="fa fa-user field-icon"></i>
                        <input type="text" name="usuario" placeholder="Nombre de usuario" required autocomplete="username">
                    </div>
                </div>

                <div class="field-group">
                    <label class="field-label">Contraseña</label>
                    <div class="field-wrap">
                        <i class="fa fa-lock field-icon"></i>
                        <input type="password" id="clave" name="clave" placeholder="••••••••" required autocomplete="current-password">
                        <i class="fa fa-eye toggle-pass" onclick="togglePassword()" title="Mostrar/ocultar contraseña"></i>
                    </div>
                </div>

                <button type="submit" class="btn-login">
                    <i class="fa fa-arrow-right-to-bracket"></i>
                    Ingresar
                </button>

            </form>

            <p class="frase">"Cuidamos tu salud, cuidamos tu vida"</p>

        </div>
    </div>

</div>

<script>
    function togglePassword() {
        const input = document.getElementById('clave');
        const icon  = document.querySelector('.toggle-pass');
        if (input.type === 'password') {
            input.type = 'text';
            icon.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
            input.type = 'password';
            icon.classList.replace('fa-eye-slash', 'fa-eye');
        }
    }
</script>

</body>
</html>
