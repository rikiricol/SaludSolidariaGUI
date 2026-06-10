<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Pacientes - Salud Solidaria</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/pacientes.css">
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
        <p class="sub">Salud Solidaria · Padrón</p>
        <p class="name">Gestión de <span>Pacientes</span></p>
    </div>

    <%-- ACTIONS BAR ────────────────────────────────────────── --%>
    <div class="actions-bar">
        <p class="section-label">
            Padrón de beneficiarios
            <c:if test="${not empty pacientes}">
                &nbsp;·&nbsp; ${fn:length(pacientes)} registros
            </c:if>
        </p>
        <c:if test="${puedeRegistrar}">
            <button type="button" class="btn-nueva" onclick="abrirModal('modalPaciente')">
                <i class="fa fa-user-plus"></i> Nuevo Paciente
            </button>
        </c:if>
    </div>

    <%-- PATIENT CARDS ──────────────────────────────────────── --%>
    <c:choose>
        <c:when test="${empty pacientes}">
            <div class="empty-state">
                <i class="fa fa-folder-open"></i>
                <h3>No hay pacientes registrados aún</h3>
                <p>Tu padrón está listo para recibir información. Comienza agregando al primer beneficiario.</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="pacientes-grid">
                <c:forEach items="${pacientes}" var="p" varStatus="loop">
                    <div class="paciente-card ${p.vulnerable ? 'vulnerable' : ''}"
                         style="animation-delay: ${loop.index * 55}ms">

                        <%-- STRIP AVATAR ───────────────────────── --%>
                        <div class="pac-strip ${p.vulnerable ? 'vulnerable-strip' : ''}">

                            <c:if test="${p.vulnerable}">
                                <div class="vuln-badge">
                                    <i class="fa fa-triangle-exclamation"></i> VULNERABLE
                                </div>
                            </c:if>

                            <div class="pac-avatar">
                                ${fn:substring(p.nombres, 0, 1)}${fn:substring(p.apellidos, 0, 1)}
                            </div>
                            <p class="pac-fullname">${p.nombres} ${p.apellidos}</p>
                            <p class="pac-dni">DNI ${p.dni}</p>
                            <span class="genero-pill">
                                <c:choose>
                                    <c:when test="${p.genero == 'FEMENINO'}"><i class="fa fa-venus"></i> Femenino</c:when>
                                    <c:when test="${p.genero == 'MASCULINO'}"><i class="fa fa-mars"></i> Masculino</c:when>
                                    <c:otherwise>${p.genero}</c:otherwise>
                                </c:choose>
                            </span>
                        </div>

                        <%-- DATOS DE CONTACTO ──────────────────── --%>
                        <div class="pac-body">
                            <div class="info-row">
                                <div class="icon-box"><i class="fa fa-phone"></i></div>
                                <span>${p.telefono}</span>
                            </div>
                            <div class="info-row">
                                <div class="icon-box"><i class="fa fa-location-dot"></i></div>
                                <span>${p.direccion}</span>
                            </div>
                            <div class="info-row">
                                <div class="icon-box"><i class="fa fa-cake-candles"></i></div>
                                <span>${p.fechaNacimiento}</span>
                            </div>
                            <div class="info-row">
                                <div class="icon-box"><i class="fa fa-id-card"></i></div>
                                <span>ID #${p.id}</span>
                            </div>
                        </div>

                        <%-- ACCIONES ───────────────────────────── --%>
                        <div class="pac-footer">
                            <a href="pacientes?accion=buscar&id=${p.id}" class="btn-icon edit" title="Editar paciente">
                                <i class="fa fa-pencil"></i>
                            </a>
                            <button type="button" class="btn-icon del"
                                    onclick="confirmarEliminar(${p.id})" title="Eliminar paciente">
                                <i class="fa fa-trash"></i>
                            </button>
                        </div>

                    </div><%-- /paciente-card --%>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

</div><%-- /main-container --%>


<%-- ═══════════════════════════════════════════════════════════
     MODAL: REGISTRAR / EDITAR PACIENTE
════════════════════════════════════════════════════════════ --%>
<c:set var="edit" value="${not empty pacienteEditar}" />
<div id="modalPaciente" class="modal-overlay" style="${edit ? 'display:flex;' : 'display:none;'}">
    <div class="modal-box">
        <div class="modal-header">
            <h3>
                <i class="fa ${edit ? 'fa-user-pen' : 'fa-user-plus'}"></i>
                ${edit ? 'Actualizar Paciente' : 'Nuevo Registro de Paciente'}
            </h3>
            <button type="button" class="close-modal" onclick="cerrarModal('modalPaciente')">&times;</button>
        </div>

        <form action="pacientes" method="post">
            <input type="hidden" name="accion" value="${edit ? 'editar' : 'registrar'}">
            <c:if test="${edit}">
                <input type="hidden" name="id" value="${pacienteEditar.id}">
            </c:if>

            <div class="grid-2">
                <div>
                    <label class="form-label">DNI</label>
                    <input type="text" name="dni" value="${pacienteEditar.dni}" required class="form-input" placeholder="Ej. 75482163">

                    <label class="form-label">Nombres</label>
                    <input type="text" name="nombres" value="${pacienteEditar.nombres}" required class="form-input" placeholder="Nombres completos">

                    <label class="form-label">Apellidos</label>
                    <input type="text" name="apellidos" value="${pacienteEditar.apellidos}" required class="form-input" placeholder="Apellidos">

                    <label class="form-label">Fecha de Nacimiento</label>
                    <input type="date" name="fechaNacimiento" value="${pacienteEditar.fechaNacimiento}" required class="form-input">
                </div>
                <div>
                    <label class="form-label">Género</label>
                    <select name="genero" required class="form-select">
                        <option value="">Seleccione...</option>
                        <option value="FEMENINO"  ${pacienteEditar.genero == 'FEMENINO'  ? 'selected' : ''}>Femenino</option>
                        <option value="MASCULINO" ${pacienteEditar.genero == 'MASCULINO' ? 'selected' : ''}>Masculino</option>
                    </select>

                    <label class="form-label">Teléfono</label>
                    <input type="text" name="telefono" value="${pacienteEditar.telefono}" required class="form-input" placeholder="Ej. 987654321">

                    <label class="form-label">Dirección</label>
                    <input type="text" name="direccion" value="${pacienteEditar.direccion}" required class="form-input" placeholder="Dirección completa">

                    <%-- CHECKBOX VULNERABLE ─────────────────── --%>
                    <div class="vuln-check-wrap">
                        <input type="checkbox" name="vulnerable" id="chkVulnerable"
                               ${pacienteEditar.vulnerable ? 'checked' : ''}>
                        <div>
                            <label for="chkVulnerable">Paciente Vulnerable</label>
                            <small>Requiere atención o apoyo prioritario</small>
                        </div>
                    </div>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-secondary-modal" onclick="cerrarModal('modalPaciente')">Cancelar</button>
                <button type="submit" class="btn-primary">
                    <i class="fa fa-save"></i> Guardar Datos
                </button>
            </div>
        </form>
    </div>
</div>


<%-- ═══════════════════════════════════════════════════════════
     MODAL: CONFIRMAR ELIMINAR
════════════════════════════════════════════════════════════ --%>
<div id="modalConfirmarEliminar" class="modal-overlay" style="display:none;">
    <div class="modal-box modal-confirm">
        <div style="color:#c62828;font-size:50px;margin-bottom:1rem;">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>
        <h3 style="font-family:'Playfair Display',serif;font-size:22px;color:#1a2e1a;margin-bottom:.5rem;">¿Eliminar paciente?</h3>
        <p style="color:#7a9e7a;font-size:14px;line-height:1.65;margin:12px 0 28px;">
            Se eliminará el registro del paciente del padrón.<br>
            <strong style="color:#c62828">Esta acción no se puede deshacer.</strong>
        </p>
        <div style="display:flex;gap:12px;justify-content:center;">
            <button type="button" class="btn-secondary-modal" onclick="cerrarModal('modalConfirmarEliminar')">
                No, volver
            </button>
            <a id="linkEliminar" href="#" class="btn-danger-link">
                Sí, eliminar
            </a>
        </div>
    </div>
</div>


<jsp:include page="/views/components/footer.jsp" />
<jsp:include page="/views/components/sidebar-end.jsp" />

<script>
    function abrirModal(id) {
        document.getElementById(id).style.display = 'flex';
    }
    function cerrarModal(id) {
        document.getElementById(id).style.display = 'none';
        if (id === 'modalPaciente' && window.location.search.includes('accion=buscar')) {
            window.location.href = 'pacientes';
        }
    }
    function confirmarEliminar(id) {
        document.getElementById('linkEliminar').href = 'pacientes?accion=eliminar&id=' + id;
        abrirModal('modalConfirmarEliminar');
    }
</script>

<c:if test="${edit}">
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            abrirModal('modalPaciente');
        });
    </script>
</c:if>

</body>
</html>
