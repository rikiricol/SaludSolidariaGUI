<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dashboard.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/assets/img/logosalud.png">
</head>
<body>

<jsp:include page="/views/components/sidebar.jsp" />
<jsp:include page="/views/components/header.jsp" />

<div class="main-container">

    <%-- GREETING ──────────────────────────────────────────── --%>
    <div class="portal-greeting">
        <p class="sub">Salud Solidaria · Panel de Control</p>
        <p class="name">Bienvenido al <span>Sistema</span></p>
    </div>

    <%-- ALERTA SIN PERMISO ─────────────────────────────────── --%>
    <c:if test="${param.msg == 'sinpermiso'}">
        <div class="alert-sinpermiso">
            <i class="fa fa-triangle-exclamation"></i>
            No tienes permisos para acceder a ese módulo.
        </div>
    </c:if>

    <%-- STATS ──────────────────────────────────────────────── --%>
    <p class="section-label">Resumen general</p>
    <div class="stats-grid">

        <div class="stat-card c1" style="animation-delay:0ms">
            <div class="stat-icon teal"><i class="fa fa-user-injured"></i></div>
            <p class="stat-label">Pacientes</p>
            <p class="stat-value">${totalPacientes}</p>
        </div>

        <div class="stat-card c2" style="animation-delay:60ms">
            <div class="stat-icon blue"><i class="fa fa-user-doctor"></i></div>
            <p class="stat-label">Médicos</p>
            <p class="stat-value">${totalMedicos}</p>
        </div>

        <div class="stat-card c3" style="animation-delay:120ms">
            <div class="stat-icon amber"><i class="fa fa-calendar-check"></i></div>
            <p class="stat-label">Citas</p>
            <p class="stat-value">${totalCitas}</p>
        </div>

        <div class="stat-card c4" style="animation-delay:180ms">
            <div class="stat-icon pink"><i class="fa fa-hand-holding-dollar"></i></div>
            <p class="stat-label">Donaciones</p>
            <p class="stat-value">${totalDonaciones}</p>
        </div>

        <div class="stat-card c5" style="animation-delay:240ms">
            <div class="stat-icon green"><i class="fa fa-hands-holding-circle"></i></div>
            <p class="stat-label">Apoyos Sociales</p>
            <p class="stat-value">${totalApoyos}</p>
        </div>

    </div>

    <%-- ACCESOS RÁPIDOS ────────────────────────────────────── --%>
    <p class="section-label">Accesos rápidos</p>
    <div class="accesos-grid">
        <a href="${pageContext.request.contextPath}/pacientes" class="acceso-btn">
            <div class="acceso-icon" style="background:#e0f2f1;color:#00897b"><i class="fa fa-user-injured"></i></div>
            <span class="acceso-label">Pacientes</span>
        </a>
        <a href="${pageContext.request.contextPath}/medicos" class="acceso-btn">
            <div class="acceso-icon" style="background:#e3f2fd;color:#1565c0"><i class="fa fa-user-doctor"></i></div>
            <span class="acceso-label">Médicos</span>
        </a>
        <a href="${pageContext.request.contextPath}/citas" class="acceso-btn">
            <div class="acceso-icon" style="background:#fff8e1;color:#f57f17"><i class="fa fa-calendar-check"></i></div>
            <span class="acceso-label">Citas</span>
        </a>
        <a href="${pageContext.request.contextPath}/donaciones" class="acceso-btn">
            <div class="acceso-icon" style="background:#fce4ec;color:#c2185b"><i class="fa fa-hand-holding-dollar"></i></div>
            <span class="acceso-label">Donaciones</span>
        </a>
        <a href="${pageContext.request.contextPath}/apoyos" class="acceso-btn">
            <div class="acceso-icon" style="background:#e8f5e9;color:#2e7d32"><i class="fa fa-hands-holding-circle"></i></div>
            <span class="acceso-label">Apoyos Sociales</span>
        </a>
        <a href="${pageContext.request.contextPath}/usuarios" class="acceso-btn">
            <div class="acceso-icon" style="background:#f3e5f5;color:#6a1b9a"><i class="fa fa-users-gear"></i></div>
            <span class="acceso-label">Usuarios</span>
        </a>
    </div>

    <%-- FLUJO OPERATIVO ────────────────────────────────────── --%>
    <p class="section-label">Flujo operativo del sistema</p>
    <div class="flujo-card">
        <div class="flujo-header">
            <i class="fa fa-diagram-project"></i>
            <h3>¿Cómo opera Salud Solidaria?</h3>
        </div>
        <div class="flujo-body">
            <div class="flujo-step">
                <div class="step-num">1</div>
                <p class="step-text"><strong>Registrar paciente</strong> en el padrón de beneficiarios del sistema.</p>
            </div>
            <div class="flujo-step">
                <div class="step-num">2</div>
                <p class="step-text"><strong>Registrar médico</strong> especialista con sus días y horarios disponibles.</p>
            </div>
            <div class="flujo-step">
                <div class="step-num">3</div>
                <p class="step-text"><strong>Agendar cita médica</strong> para el paciente según la disponibilidad del médico.</p>
            </div>
            <div class="flujo-step">
                <div class="step-num">4</div>
                <p class="step-text"><strong>Registrar donaciones</strong> de dinero, medicinas o insumos recibidos.</p>
            </div>
            <div class="flujo-step">
                <div class="step-num">5</div>
                <p class="step-text"><strong>Asignar apoyos sociales</strong> a pacientes vulnerables con los recursos disponibles.</p>
            </div>
        </div>
    </div>

</div><%-- /main-container --%>

<jsp:include page="/views/components/footer.jsp" />
<jsp:include page="/views/components/sidebar-end.jsp" />

</body>
</html>
