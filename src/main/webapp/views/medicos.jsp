<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Staff Médico - Salud Solidaria</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/medicos.css"> 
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
        <p class="sub">Salud Solidaria · Administración</p>
        <p class="name">Staff <span>Médico</span></p>
    </div>

    <%-- ALERTAS ────────────────────────────────────────────── --%>
    <c:if test="${not empty param.msg}">
        <c:choose>
            <c:when test="${param.msg == 'eliminado' || param.msg == 'editado' || param.msg == 'registrado'}">
                <div class="alert-banner success">
                    <i class="fa fa-circle-check"></i>
                    <c:choose>
                        <c:when test="${param.msg == 'eliminado'}">Médico y sus citas asociadas eliminados correctamente.</c:when>
                        <c:when test="${param.msg == 'registrado'}">Nuevo médico registrado con éxito.</c:when>
                        <c:when test="${param.msg == 'editado'}">Información actualizada correctamente.</c:when>
                    </c:choose>
                </div>
            </c:when>
            <c:otherwise>
                <div class="alert-banner danger">
                    <i class="fa fa-circle-xmark"></i>
                    Hubo un error al procesar la solicitud.
                </div>
            </c:otherwise>
        </c:choose>
    </c:if>

    <%-- ACTIONS BAR ────────────────────────────────────────── --%>
    <div class="actions-bar">
        <p class="section-label">
            Personal registrado
            <c:if test="${not empty medicos}">
                &nbsp;·&nbsp; <c:out value="${fn:length(medicos)}" default="" /> especialistas
            </c:if>
        </p>
        <c:if test="${puedeRegistrar}">
            <button type="button" class="btn-nueva" onclick="abrirModal('modalMedico')">
                <i class="fa fa-user-plus"></i> Registrar Médico
            </button>
        </c:if>
    </div>

    <%-- MÉDICO CARDS ───────────────────────────────────────── --%>
    <c:choose>
        <c:when test="${empty medicos}">
            <div class="empty-state">
                <i class="fa fa-stethoscope"></i>
                <h3>No hay registros</h3>
                <p>Comienza agregando especialistas al staff médico.</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="medicos-grid">
                <c:forEach items="${medicos}" var="m" varStatus="loop">
                    <div class="medico-card" style="animation-delay: ${loop.index * 60}ms">

                        <%-- AVATAR STRIP ──────────────────────────── --%>
                        <div class="card-avatar-strip">
                            <%-- Iniciales del nombre --%>
                            <div class="avatar-circle">
                                ${fn:substring(m.nombres, 0, 1)}${fn:substring(m.apellidos, 0, 1)}
                            </div>
                            <p class="medico-fullname">Dr(a). ${m.nombres} ${m.apellidos}</p>
                            <p class="medico-cmp">CMP ${m.cmp}</p>
                            <span class="esp-badge">${m.especialidad}</span>
                        </div>

                        <%-- CONTACTO ──────────────────────────────── --%>
                        <div class="card-body">
                            <div class="contact-item">
                                <i class="fa fa-phone"></i>
                                <span>${m.telefono}</span>
                            </div>
                            <div class="contact-item">
                                <i class="fa fa-envelope"></i>
                                <span>${m.correo}</span>
                            </div>
                            <div class="contact-item">
                                <i class="fa fa-id-badge"></i>
                                <span>ID #${m.id}</span>
                            </div>
                        </div>

                        <%-- ACCIONES ──────────────────────────────── --%>
                        <div class="card-footer">
                            <a href="medicos?accion=buscar&id=${m.id}" class="btn-icon edit" title="Editar médico">
                                <i class="fa fa-pencil"></i>
                            </a>
                            <c:if test="${puedeEliminar}">
                                <button type="button" class="btn-icon del"
                                        onclick="confirmarEliminar(${m.id})" title="Eliminar médico">
                                    <i class="fa fa-trash"></i>
                                </button>
                            </c:if>
                        </div>

                    </div><%-- /medico-card --%>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

</div><%-- /main-container --%>


<%-- ═══════════════════════════════════════════════════════════
     MODAL: REGISTRO / EDICIÓN
════════════════════════════════════════════════════════════ --%>
<c:set var="edit" value="${not empty medicoEditar}" />
<div id="modalMedico" class="modal-overlay" style="${edit ? 'display:flex;' : 'display:none;'}">
    <div class="modal-box">
        <div class="modal-header">
            <h3>
                <i class="fa ${edit ? 'fa-user-pen' : 'fa-user-plus'}"></i>
                ${edit ? 'Actualizar Médico' : 'Nuevo Médico'}
            </h3>
            <button type="button" class="close-modal" onclick="cerrarModal('modalMedico')">&times;</button>
        </div>
        <form action="medicos" method="post">
            <input type="hidden" name="accion" value="${edit ? 'editar' : 'registrar'}">
            <c:if test="${edit}">
                <input type="hidden" name="id" value="${medicoEditar.id}">
            </c:if>

            <div class="grid-2">
                <div>
                    <label class="form-label">CMP</label>
                    <input type="text" name="cmp" value="${medicoEditar.cmp}" required class="form-input" placeholder="Ej. 123456">

                    <label class="form-label">Nombres</label>
                    <input type="text" name="nombres" value="${medicoEditar.nombres}" required class="form-input" placeholder="Nombres del médico">

                    <label class="form-label">Apellidos</label>
                    <input type="text" name="apellidos" value="${medicoEditar.apellidos}" required class="form-input" placeholder="Apellidos">
                </div>
                <div>
                    <label class="form-label">Especialidad</label>
                    <input type="text" name="especialidad" value="${medicoEditar.especialidad}" required class="form-input" placeholder="Ej. Cardiología">

                    <label class="form-label">Teléfono</label>
                    <input type="text" name="telefono" value="${medicoEditar.telefono}" required class="form-input" placeholder="Ej. 987654321">

                    <label class="form-label">Correo electrónico</label>
                    <input type="email" name="correo" value="${medicoEditar.correo}" required class="form-input" placeholder="correo@hospital.com">
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-secondary-modal" onclick="cerrarModal('modalMedico')">Cancelar</button>
                <button type="submit" class="btn-primary">
                    <i class="fa fa-save"></i>
                    ${edit ? 'Actualizar Datos' : 'Guardar Médico'}
                </button>
            </div>
        </form>
    </div>
</div>


<%-- ═══════════════════════════════════════════════════════════
     MODAL: CONFIRMAR ELIMINAR
════════════════════════════════════════════════════════════ --%>
<div id="modalConfirmar" class="modal-overlay" style="display:none;">
    <div class="modal-box" style="max-width:420px;text-align:center;border-top:4px solid #c62828;">
        <div style="color:#c62828;font-size:50px;margin-bottom:1rem;">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>
        <h3 style="font-family:'Playfair Display',serif;font-size:22px;color:#1a2e1a;margin-bottom:.5rem;">¿Eliminar médico?</h3>
        <p style="color:#7a9e7a;font-size:14px;line-height:1.65;margin:12px 0 28px;">
            Esta acción eliminará al médico y <strong style="color:#c62828">todas sus citas agendadas</strong>.<br>
            No se puede deshacer.
        </p>
        <div style="display:flex;gap:12px;justify-content:center;">
            <button type="button" class="btn-secondary-modal" onclick="cerrarModal('modalConfirmar')">
                No, volver
            </button>
            <a id="linkConfirmar" href="#" class="btn-danger-link">
                Sí, eliminar
            </a>
        </div>
    </div>
</div>


<jsp:include page="/views/components/footer.jsp" />

<script>
    function abrirModal(id) {
        document.getElementById(id).style.display = 'flex';
    }
    function cerrarModal(id) {
        document.getElementById(id).style.display = 'none';
        if (id === 'modalMedico') window.location.href = 'medicos';
    }
    function confirmarEliminar(id) {
        document.getElementById('linkConfirmar').href = 'medicos?accion=eliminar&id=' + id;
        abrirModal('modalConfirmar');
    }
</script>

<c:if test="${edit}">
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            abrirModal('modalMedico');
        });
    </script>
</c:if>

</body>
</html>
