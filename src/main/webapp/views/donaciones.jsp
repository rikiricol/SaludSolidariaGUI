<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Donaciones - Salud Solidaria</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
      <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/donaciones.css">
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
        <p class="sub">Salud Solidaria · Gestión</p>
        <p class="name">Control de <span>Donaciones</span></p>
    </div>

    <%-- ALERTAS ────────────────────────────────────────────── --%>
    <c:if test="${not empty param.msg}">
        <c:choose>
            <c:when test="${param.msg == 'cancelada' || param.msg == 'ok' || param.msg == 'editado'}">
                <div class="alert-banner success">
                    <i class="fa fa-circle-check"></i>
                    <c:choose>
                        <c:when test="${param.msg == 'cancelada'}">La donación ha sido anulada exitosamente.</c:when>
                        <c:when test="${param.msg == 'editado'}">Registro actualizado correctamente.</c:when>
                        <c:otherwise>Operación realizada con éxito.</c:otherwise>
                    </c:choose>
                </div>
            </c:when>
            <c:otherwise>
                <div class="alert-banner danger">
                    <i class="fa fa-circle-xmark"></i>
                    Registro eliminado.
                </div>
            </c:otherwise>
        </c:choose>
    </c:if>

    <%-- STATS CARDS ────────────────────────────────────────── --%>
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon dinero"><i class="fa fa-coins"></i></div>
            <p class="stat-label">Donaciones en Dinero</p>
            <p class="stat-value">
                S/. <c:set var="totalDinero" value="0" />
                <c:forEach items="${donaciones}" var="d">
                    <c:if test="${d.tipo == 'DINERO' && d.estado != 'CANCELADA'}">
                        <c:set var="totalDinero" value="${totalDinero + d.monto}" />
                    </c:if>
                </c:forEach>
                ${totalDinero}
            </p>
        </div>
        <div class="stat-card">
            <div class="stat-icon medicinas"><i class="fa fa-pills"></i></div>
            <p class="stat-label">Medicinas</p>
            <p class="stat-value">
                <c:set var="totalMed" value="0" />
                <c:forEach items="${donaciones}" var="d">
                    <c:if test="${d.tipo == 'MEDICINAS' && d.estado != 'CANCELADA'}">
                        <c:set var="totalMed" value="${totalMed + d.cantidad}" />
                    </c:if>
                </c:forEach>
                ${totalMed} <span style="font-size:14px;color:#7a9e7a;font-family:'DM Sans',sans-serif">uds.</span>
            </p>
        </div>
        <div class="stat-card">
            <div class="stat-icon insumos"><i class="fa fa-boxes-stacked"></i></div>
            <p class="stat-label">Insumos</p>
            <p class="stat-value">
                <c:set var="totalIns" value="0" />
                <c:forEach items="${donaciones}" var="d">
                    <c:if test="${d.tipo == 'INSUMOS' && d.estado != 'CANCELADA'}">
                        <c:set var="totalIns" value="${totalIns + d.cantidad}" />
                    </c:if>
                </c:forEach>
                ${totalIns} <span style="font-size:14px;color:#7a9e7a;font-family:'DM Sans',sans-serif">uds.</span>
            </p>
        </div>
    </div>

    <%-- BARRA DE ACCIONES ──────────────────────────────────── --%>
    <div class="actions-bar">
        <p class="section-label">Listado de donaciones</p>
        <c:if test="${empty puedeRegistrar || puedeRegistrar}">
            <button type="button" class="btn-nueva" onclick="abrirModal('modalDonacion')">
                <i class="fa fa-hand-holding-dollar"></i> Nueva Donación
            </button>
        </c:if>
    </div>

    <%-- DONATION CARDS ─────────────────────────────────────── --%>
    <c:choose>
        <c:when test="${empty donaciones}">
            <div class="empty-state">
                <i class="fa fa-hand-holding-heart"></i>
                <p>No hay donaciones registradas aún.<br>¡Sé el primero en aportar!</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="donations-list">
                <c:forEach items="${donaciones}" var="d" varStatus="loop">
                    <div class="donation-card ${d.estado == 'CANCELADA' ? 'cancelada' : ''}"
                         style="animation-delay: ${loop.index * 60}ms">

                        <%-- STRIP SUPERIOR ─────────────────────── --%>
                        <div class="card-strip">
                            <div class="card-strip-left">
                                <div class="tipo-circle ${d.tipo.toLowerCase()}">
                                    <c:choose>
                                        <c:when test="${d.tipo == 'DINERO'}"><i class="fa fa-coins"></i></c:when>
                                        <c:when test="${d.tipo == 'MEDICINAS'}"><i class="fa fa-pills"></i></c:when>
                                        <c:otherwise><i class="fa fa-boxes-stacked"></i></c:otherwise>
                                    </c:choose>
                                </div>
                                <div>
                                    <p class="donante-name">${d.donante}</p>
                                    <p class="donante-meta">ID #${d.id} &nbsp;·&nbsp; ${d.fecha}</p>
                                </div>
                            </div>
                            <div class="estado-pill ${d.estado == 'CANCELADA' ? 'cancelada' : 'activa'}">
                                <i class="fa ${d.estado == 'CANCELADA' ? 'fa-ban' : 'fa-check'}" style="font-size:9px"></i>
                                ${d.estado}
                            </div>
                        </div>

                        <%-- BODY ───────────────────────────────── --%>
                        <div class="card-body">
                            <div class="detail-item">
                                <label>Tipo</label>
                                <p><span class="tipo-badge ${d.tipo.toLowerCase()}">${d.tipo}</span></p>
                            </div>
                            <div class="detail-item">
                                <label>Descripción</label>
                                <p>${d.descripcion}</p>
                            </div>
                            <div class="detail-item">
                                <label>Monto / Cantidad</label>
                                <c:choose>
                                    <c:when test="${d.tipo == 'DINERO'}">
                                        <p class="monto">S/. ${d.monto}</p>
                                    </c:when>
                                    <c:otherwise>
                                        <p>${d.cantidad} unidades</p>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="card-actions">
                                <c:if test="${d.estado != 'CANCELADA'}">
                                    <a href="donaciones?accion=buscar&id=${d.id}" class="btn-icon edit" title="Editar">
                                        <i class="fa fa-pencil"></i>
                                    </a>
                                    <c:if test="${puedeEliminar}">
                                        <button type="button" class="btn-icon cancel"
                                                onclick="confirmarCancelacion(${d.id})" title="Anular donación">
                                            <i class="fa fa-rectangle-xmark"></i>
                                        </button>
                                    </c:if>
                                </c:if>
                            </div>
                        </div>

                    </div><%-- /donation-card --%>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

</div><%-- /main-container --%>


<%-- ═══════════════════════════════════════════════════════════
     MODAL: REGISTRAR / EDITAR DONACIÓN
════════════════════════════════════════════════════════════ --%>
<c:set var="edit" value="${not empty donacionEditar}" />
<div id="modalDonacion" class="modal-overlay" style="${edit ? 'display:flex;' : 'display:none;'}">
    <div class="modal-box">
        <div class="modal-header">
            <h3><i class="fa fa-hand-holding-heart"></i> ${edit ? 'Editar Registro' : 'Registrar Nueva Donación'}</h3>
            <button type="button" class="close-modal" onclick="cerrarModal('modalDonacion')">&times;</button>
        </div>
        <form action="donaciones" method="post">
            <input type="hidden" name="accion" value="${edit ? 'editar' : 'registrar'}">
            <c:if test="${edit}">
                <input type="hidden" name="id" value="${donacionEditar.id}">
            </c:if>
            <div class="grid-2">
                <div>
                    <label class="form-label">Donante</label>
                    <input type="text" name="donante" value="${donacionEditar.donante}" required class="form-input" placeholder="Nombre del donante">

                    <label class="form-label">Tipo de donación</label>
                    <select name="tipo" required class="form-select">
                        <option value="DINERO"    ${donacionEditar.tipo == 'DINERO'    ? 'selected' : ''}>Dinero</option>
                        <option value="MEDICINAS" ${donacionEditar.tipo == 'MEDICINAS' ? 'selected' : ''}>Medicinas</option>
                        <option value="INSUMOS"   ${donacionEditar.tipo == 'INSUMOS'   ? 'selected' : ''}>Insumos</option>
                    </select>

                    <label class="form-label">Descripción</label>
                    <input type="text" name="descripcion" value="${donacionEditar.descripcion}" required class="form-input" placeholder="Detalle del aporte">
                </div>
                <div>
                    <label class="form-label">Monto (S/.)</label>
                    <input type="number" step="0.01" name="monto" value="${donacionEditar.monto}" class="form-input" placeholder="0.00">

                    <label class="form-label">Cantidad (unidades)</label>
                    <input type="number" name="cantidad" value="${donacionEditar.cantidad}" class="form-input" placeholder="0">

                    <label class="form-label">Fecha</label>
                    <input type="date" name="fecha" value="${donacionEditar.fecha}" required class="form-input">
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn-secondary-modal" onclick="cerrarModal('modalDonacion')">Cancelar</button>
                <button type="submit" class="btn-primary">
                    <i class="fa fa-save"></i> Guardar
                </button>
            </div>
        </form>
    </div>
</div>


<%-- ═══════════════════════════════════════════════════════════
     MODAL: CONFIRMAR ANULACIÓN (corazón roto)
════════════════════════════════════════════════════════════ --%>
<div id="modalConfirmarCancelacion" class="modal-overlay" style="display:none;">
    <div class="modal-box" style="max-width:420px;text-align:center;border-top:4px solid #c62828;">
        <div class="heart-anim" style="color:#c62828;font-size:54px;margin-bottom:1rem;">
            <i class="fa-solid fa-heart-crack"></i>
        </div>
        <h3 style="font-family:'Playfair Display',serif;font-size:22px;color:#1a2e1a;margin-bottom:.5rem;">¿Anular esta donación?</h3>
        <p style="color:#7a9e7a;font-size:14px;line-height:1.65;margin:12px 0 28px;">
            Al confirmar, el registro pasará a estado <strong style="color:#c62828">CANCELADO</strong>.<br>
            Úsalo solo si hubo un error en el ingreso.
        </p>
        <div style="display:flex;gap:12px;justify-content:center;">
            <button type="button" class="btn-secondary-modal" onclick="cerrarModal('modalConfirmarCancelacion')">
                Regresar
            </button>
            <a id="btnConfirmarCancelado" href="#" class="btn-danger">
                Confirmar anulación
            </a>
        </div>
    </div>
</div>


<%-- ═══════════════════════════════════════════════════════════
     MODAL: GRACIAS
════════════════════════════════════════════════════════════ --%>
<div id="modalGracias" class="modal-overlay" style="display:none;">
    <div class="modal-box" style="max-width:440px;text-align:center;padding:2.5rem;">
        <div class="heartbeat" style="font-size:54px;color:#c62828;margin-bottom:1rem;">
            <i class="fa fa-heart"></i>
        </div>
        <h3 style="font-family:'Playfair Display',serif;font-size:22px;color:#1a2e1a;margin-bottom:.5rem;">¡Gracias por tu apoyo!</h3>
        <p style="color:#7a9e7a;font-size:14px;line-height:1.65;margin:10px 0 24px;">
            Tu donación ha sido registrada.<br>
            <strong style="color:#004d40">¡Te lo agradecemos de todo corazón!</strong>
        </p>
        <button type="button" class="btn-primary" onclick="cerrarModal('modalGracias')" style="width:100%;padding:12px;">
            Entendido
        </button>
    </div>
</div>


<jsp:include page="/views/components/footer.jsp" />

<script src="${pageContext.request.contextPath}/assets/js/citas.js"></script>

<c:if test="${edit}">
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            abrirModal('modalDonacion');
        });
    </script>
</c:if>

</body>
</html>
