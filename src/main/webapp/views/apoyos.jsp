<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Apoyos Sociales - Salud Solidaria</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/apoyos.css">

    <!-- Iconos & Fuentes -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href=".../assets/css/styles.css">   <!-- global -->
<link rel="stylesheet" href=".../assets/css/apoyos.css">   <!-- módulo -->

    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/assets/img/logosalud.png">
</head>
<body>

<jsp:include page="/views/components/sidebar.jsp" />
<jsp:include page="/views/components/header.jsp" />

<div class="main-container">

    <%-- GREETING --%>
    <div class="portal-greeting">
        <p class="sub">Salud Solidaria · Bienestar Social</p>
        <p class="name">Apoyos <span>Sociales</span></p>
    </div>

    <%-- ALERTAS --%>
    <c:if test="${not empty param.msg}">
        <c:choose>
            <c:when test="${param.msg == 'ok' || param.msg == 'editado' || param.msg == 'eliminado'}">
                <div class="alert-banner success">
                    <i class="fa fa-circle-check"></i>
                    <c:choose>
                        <c:when test="${param.msg == 'ok'}">Apoyo registrado correctamente.</c:when>
                        <c:when test="${param.msg == 'editado'}">Registro actualizado con éxito.</c:when>
                        <c:when test="${param.msg == 'eliminado'}">El registro ha sido eliminado.</c:when>
                    </c:choose>
                </div>
            </c:when>
            <c:otherwise>
                <div class="alert-banner danger">
                    <i class="fa fa-circle-xmark"></i>
                    Error al procesar la solicitud.
                </div>
            </c:otherwise>
        </c:choose>
    </c:if>

    <%-- ACTIONS BAR --%>
    <div class="actions-bar">
        <p class="section-label">Historial de entregas</p>
        <c:if test="${empty puedeRegistrar || puedeRegistrar}">
            <button type="button" class="btn-nueva" onclick="abrirModal('modalApoyo')">
                <i class="fa fa-hand-holding-heart"></i> Nuevo Apoyo
            </button>
        </c:if>
    </div>

    <%-- APOYO CARDS --%>
    <c:choose>
        <c:when test="${empty apoyos}">
            <div class="empty-state">
                <i class="fa fa-hands-holding-circle"></i>
                <h3>Sin registros aún</h3>
                <p>Comienza registrando el primer apoyo social entregado.</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="apoyos-list">
                <c:forEach items="${apoyos}" var="a" varStatus="loop">
                    <div class="apoyo-card" style="animation-delay: ${loop.index * 100}ms;">

                        <div class="apoyo-strip">
                            <div class="strip-left">
                                <div class="pac-avatar">${fn:substring(a.pacienteNombre, 0, 2)}</div>
                                <div>
                                    <p class="pac-name">${a.pacienteNombre}</p>
                                    <p class="pac-meta">Registro #${a.id}</p>
                                </div>
                            </div>
                            <div class="donacion-pill">
                                <i class="fa fa-box-open"></i>
                                ${a.donacionNombre}
                            </div>
                        </div>

                        <div class="apoyo-body">
                            <div class="detail-item">
                                <label>Recurso / Donación</label>
                                <p><i class="fa fa-box-open"></i> ${a.donacionNombre}</p>
                            </div>
                            <div class="detail-item">
                                <label>Fecha de entrega</label>
                                <p><i class="fa fa-calendar-days"></i> ${a.fecha}</p>
                            </div>
                            <div class="detail-item">
                                <label>Responsable</label>
                                <p><i class="fa fa-user-tie"></i> ${a.responsable}</p>
                            </div>
                            <div class="card-actions">
                                <a href="apoyos?accion=buscar&id=${a.id}" class="btn-icon edit" title="Editar">
                                    <i class="fa fa-pencil"></i>
                                </a>
                                <a href="apoyos?accion=eliminar&id=${a.id}"
                                   class="btn-icon del" title="Eliminar"
                                   onclick="return confirmarEliminar(event, this.href)">
                                    <i class="fa fa-trash"></i>
                                </a>
                            </div>
                        </div>

                        <c:if test="${not empty a.detalle}">
                            <div class="detalle-box">
                                <label>Detalle / Justificación</label>
                                <p>${a.detalle}</p>
                            </div>
                        </c:if>

                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

</div>


<%-- MODAL: REGISTRAR / EDITAR APOYO --%>
<c:set var="edit" value="${not empty apoyoEditar}" />
<div id="modalApoyo" class="modal-overlay" style="${edit ? 'display:flex;' : 'display:none;'}">
    <div class="modal-box">
        <div class="modal-header">
            <h3>
                <i class="fa ${edit ? 'fa-pen-to-square' : 'fa-hand-holding-heart'}"></i>
                ${edit ? 'Editar Apoyo' : 'Registrar Entrega de Apoyo'}
            </h3>
            <button type="button" class="close-modal" onclick="cerrarModal('modalApoyo')">&times;</button>
        </div>
        <form action="apoyos" method="post">
            <input type="hidden" name="accion" value="${edit ? 'editar' : 'registrar'}">
            <c:if test="${edit}">
                <input type="hidden" name="id" value="${apoyoEditar.id}">
            </c:if>
            <div class="grid-2">
                <div>
                    <label class="form-label">Paciente Beneficiario</label>
                    <select name="pacienteId" required class="form-select">
                        <option value="">Seleccione un paciente...</option>
                        <c:forEach items="${pacientes}" var="p">
                            <option value="${p.id}" ${apoyoEditar.pacienteId == p.id ? 'selected' : ''}>
                                ${p.nombres} ${p.apellidos}
                            </option>
                        </c:forEach>
                    </select>

                    <label class="form-label">Donación / Recurso Asignado</label>
                    <input type="text" name="donacionDescripcion" required
                           class="form-input" placeholder="Ej: Medicina, Silla de ruedas">

                    <label class="form-label">Fecha de Entrega</label>
                    <input type="date" name="fecha" value="${apoyoEditar.fecha}" required class="form-input">
                </div>
                <div>
                    <label class="form-label">Personal Responsable</label>
                    <input type="text" name="responsable" value="${apoyoEditar.responsable}"
                           placeholder="Nombre del encargado" required class="form-input">

                    <label class="form-label">Detalle o Justificación</label>
                    <textarea name="detalle" rows="5" required class="form-textarea"
                              style="margin-top:4px" placeholder="Describa el motivo del apoyo...">${apoyoEditar.detalle}</textarea>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn-secondary-modal" onclick="cerrarModal('modalApoyo')">Cancelar</button>
                <button type="submit" class="btn-primary">
                    <i class="fa fa-save"></i> Guardar Registro
                </button>
            </div>
        </form>
    </div>
</div>


<%-- MODAL: CONFIRMAR ELIMINAR --%>
<div id="modalConfirmarEliminar" class="modal-overlay" style="display:none;">
    <div class="modal-box modal-confirm">
        <div style="color:#c62828;font-size:50px;margin-bottom:1rem;">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>
        <h3 style="font-family:'Playfair Display',serif;font-size:22px;color:#1a2e1a;margin-bottom:.5rem;">¿Eliminar registro?</h3>
        <p style="color:#7a9e7a;font-size:14px;line-height:1.65;margin:12px 0 28px;">
            Esta acción eliminará el apoyo del sistema.<br>
            <strong style="color:#c62828">No se puede deshacer.</strong>
        </p>
        <div style="display:flex;gap:12px;justify-content:center;">
            <button type="button" class="btn-secondary-modal" onclick="cerrarModal('modalConfirmarEliminar')">
                No, volver
            </button>
            <a id="linkEliminar" href="#" class="btn-danger-link">Sí, eliminar</a>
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
        if (id === 'modalApoyo' && window.location.search.includes('accion=buscar')) {
            window.location.href = 'apoyos';
        }
    }

    function confirmarEliminar(e, href) {
        e.preventDefault();
        document.getElementById('linkEliminar').href = href;
        abrirModal('modalConfirmarEliminar');
        return false;
    }
</script>

<c:if test="${edit}">
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            abrirModal('modalApoyo');
        });
    </script>
</c:if>

</body>
</html>
