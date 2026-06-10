<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Usuarios del Sistema - Salud Solidaria</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/usuarios.css"> 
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
        <p class="sub">Salud Solidaria · Sistema</p>
        <p class="name">Gestión de <span>Usuarios</span></p>
    </div>

    <%-- ALERTAS ────────────────────────────────────────────── --%>
    <c:if test="${not empty param.msg}">
        <c:choose>
            <c:when test="${param.msg == 'ok' || param.msg == 'editado' || param.msg == 'eliminado'}">
                <div class="alert-banner success">
                    <i class="fa fa-circle-check"></i>
                    <c:choose>
                        <c:when test="${param.msg == 'ok'}">Usuario registrado correctamente.</c:when>
                        <c:when test="${param.msg == 'editado'}">Datos de acceso actualizados con éxito.</c:when>
                        <c:when test="${param.msg == 'eliminado'}">Cuenta de usuario eliminada.</c:when>
                    </c:choose>
                </div>
            </c:when>
            <c:otherwise>
                <div class="alert-banner danger">
                    <i class="fa fa-circle-xmark"></i>
                    Ocurrió un error en la operación.
                </div>
            </c:otherwise>
        </c:choose>
    </c:if>

    <%-- ACTIONS BAR ────────────────────────────────────────── --%>
    <div class="actions-bar">
        <p class="section-label">Cuentas registradas</p>
        <button type="button" class="btn-nueva" onclick="abrirModal('modalUsuario')">
            <i class="fa fa-user-plus"></i> Nuevo Usuario
        </button>
    </div>

    <%-- USER CARDS ─────────────────────────────────────────── --%>
    <c:choose>
        <c:when test="${empty usuarios}">
            <div class="empty-state">
                <i class="fa fa-users-gear"></i>
                <h3>Sin cuentas registradas</h3>
                <p>Crea el primer usuario del sistema.</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="usuarios-grid">
                <c:forEach items="${usuarios}" var="u" varStatus="loop">

                    <%-- Determina clase de rol para color --%>
                    <c:set var="rolClass" value="default" />
                    <c:if test="${u.rol == 'ADMIN'}"><c:set var="rolClass" value="admin" /></c:if>
                    <c:if test="${u.rol == 'RECEPCION'}"><c:set var="rolClass" value="recepcion" /></c:if>
                    <c:if test="${u.rol == 'TRABAJO_SOCIAL'}"><c:set var="rolClass" value="trabajo_social" /></c:if>
                    <c:if test="${u.rol == 'MEDICO'}"><c:set var="rolClass" value="medico" /></c:if>

                    <div class="usuario-card" style="animation-delay: ${loop.index * 60}ms">

                        <%-- STRIP DE AVATAR ────────────────────── --%>
                        <div class="user-strip ${rolClass}" style="position:relative">
                            <%-- Indicador de usuario actual --%>
                            <c:if test="${usuario.id == u.id}">
                                <div class="you-badge">Tú</div>
                            </c:if>

                            <div class="user-avatar">
                                ${fn:toUpperCase(fn:substring(u.usuario, 0, 2))}
                            </div>
                            <p class="user-name">${u.usuario}</p>
                            <p class="user-id">ID #${u.id}</p>
                            <span class="rol-badge ${rolClass}">${u.rol}</span>
                        </div>

                        <%-- INFO ───────────────────────────────── --%>
                        <div class="user-info">
                            <div class="info-row">
                                <i class="fa fa-shield-halved"></i>
                                <span>
                                    <c:choose>
                                        <c:when test="${u.rol == 'ADMIN'}">Acceso total al sistema</c:when>
                                        <c:when test="${u.rol == 'RECEPCION'}">Gestión de citas y pacientes</c:when>
                                        <c:when test="${u.rol == 'TRABAJO_SOCIAL'}">Donaciones y apoyos sociales</c:when>
                                        <c:when test="${u.rol == 'MEDICO'}">Consulta de citas médicas</c:when>
                                        <c:otherwise>Acceso limitado</c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                            <div class="info-row">
                                <i class="fa fa-circle-user"></i>
                                <span>@${u.usuario}</span>
                            </div>
                        </div>

                        <%-- ACCIONES ───────────────────────────── --%>
                        <div class="user-footer">
                            <a href="usuarios?accion=buscar&id=${u.id}" class="btn-icon edit" title="Editar usuario">
                                <i class="fa fa-pencil"></i>
                            </a>
                            <c:if test="${usuario.id != u.id}">
                                <button type="button" class="btn-icon del"
                                        onclick="confirmarEliminar(${u.id})" title="Eliminar cuenta">
                                    <i class="fa fa-trash"></i>
                                </button>
                            </c:if>
                        </div>

                    </div><%-- /usuario-card --%>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

</div><%-- /main-container --%>


<%-- ═══════════════════════════════════════════════════════════
     MODAL: CREAR / EDITAR USUARIO
════════════════════════════════════════════════════════════ --%>
<c:set var="edit" value="${not empty usuarioEditar}" />
<div id="modalUsuario" class="modal-overlay" style="${edit ? 'display:flex;' : 'display:none;'}">
    <div class="modal-box">
        <div class="modal-header">
            <h3>
                <i class="fa ${edit ? 'fa-user-gear' : 'fa-user-plus'}"></i>
                ${edit ? 'Modificar Usuario' : 'Crear Nueva Cuenta'}
            </h3>
            <button type="button" class="close-modal" onclick="cerrarModal('modalUsuario')">&times;</button>
        </div>

        <form action="usuarios" method="post">
            <input type="hidden" name="accion" value="${edit ? 'editar' : 'registrar'}">
            <c:if test="${edit}">
                <input type="hidden" name="id" value="${usuarioEditar.id}">
            </c:if>

            <div class="grid-2">
                <div>
                    <label class="form-label">Nombre de Usuario</label>
                    <input type="text" name="usuario" value="${usuarioEditar.usuario}"
                           required autocomplete="off" class="form-input" placeholder="Ej. rgonzales">

                    <label class="form-label">Contraseña</label>
                    <input type="password" name="clave" value="${usuarioEditar.clave}"
                           required class="form-input" placeholder="••••••••">
                </div>
                <div>
                    <label class="form-label">Rol del Sistema</label>
                    <select name="rol" required class="form-select">
                        <option value="">Seleccione un nivel...</option>
                        <option value="ADMIN"          ${usuarioEditar.rol == 'ADMIN'          ? 'selected' : ''}>Administrador</option>
                        <option value="RECEPCION"      ${usuarioEditar.rol == 'RECEPCION'      ? 'selected' : ''}>Recepción</option>
                        <option value="TRABAJO_SOCIAL" ${usuarioEditar.rol == 'TRABAJO_SOCIAL' ? 'selected' : ''}>Trabajo Social</option>
                        <option value="MEDICO"         ${usuarioEditar.rol == 'MEDICO'         ? 'selected' : ''}>Médico</option>
                    </select>

                    <div style="margin-top:1.2rem;background:#f4f6f4;border-radius:10px;padding:.9rem 1rem;border:1px solid #dce8dc;">
                        <p style="font-size:11px;text-transform:uppercase;letter-spacing:.08em;color:#9eb89e;font-weight:600;margin-bottom:8px">Niveles de acceso</p>
                        <p style="font-size:12px;color:#3a5a3a;line-height:1.7">
                            <strong style="color:#c62828">Admin</strong> — acceso total<br>
                            <strong style="color:#2e7d32">Recepción</strong> — citas y pacientes<br>
                            <strong style="color:#553c9a">Trabajo Social</strong> — donaciones<br>
                            <strong style="color:#1565c0">Médico</strong> — consulta de citas
                        </p>
                    </div>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-secondary-modal" onclick="cerrarModal('modalUsuario')">Cancelar</button>
                <button type="submit" class="btn-primary">
                    <i class="fa fa-save"></i>
                    ${edit ? 'Actualizar Cuenta' : 'Crear Usuario'}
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
        <h3 style="font-family:'Playfair Display',serif;font-size:22px;color:#1a2e1a;margin-bottom:.5rem;">¿Eliminar cuenta?</h3>
        <p style="color:#7a9e7a;font-size:14px;line-height:1.65;margin:12px 0 28px;">
            Esta acción eliminará permanentemente la cuenta del usuario.<br>
            <strong style="color:#c62828">No se puede deshacer.</strong>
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

<script>
    function abrirModal(id) {
        document.getElementById(id).style.display = 'flex';
    }
    function cerrarModal(id) {
        document.getElementById(id).style.display = 'none';
        if (id === 'modalUsuario' && window.location.search.includes('accion=buscar')) {
            window.location.href = 'usuarios';
        }
    }
    function confirmarEliminar(id) {
        document.getElementById('linkEliminar').href = 'usuarios?accion=eliminar&id=' + id;
        abrirModal('modalConfirmarEliminar');
    }
</script>

<c:if test="${edit}">
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            abrirModal('modalUsuario');
        });
    </script>
</c:if>

</body>
</html>
