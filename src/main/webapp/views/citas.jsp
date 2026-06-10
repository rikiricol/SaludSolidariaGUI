<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Mis Citas - Salud Solidaria</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/citas.css">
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

    <%-- SALUDO ─────────────────────────────────────────────── --%>
    <div class="portal-greeting">
        <p class="sub">Portal del Paciente · Salud Solidaria</p>
        <p class="name">Mis <span>citas médicas</span></p>
    </div>

    <%-- ALERTAS ─────────────────────────────────────────────── --%>
    <c:if test="${param.msg == 'cancelado'}">
        <div class="alert-banner warning">
            <i class="fa fa-circle-info"></i>
            La cita médica ha sido cancelada correctamente.
        </div>
    </c:if>


    <%-- BARRA DE ACCIONES ──────────────────────────────────── --%>
    <div class="actions-bar">
        <p class="section-label">Próximas citas</p>
        <c:if test="${empty puedeRegistrar || puedeRegistrar}">
            <button type="button" class="btn-nueva-cita" onclick="abrirModal('modalCita')">
                <i class="fa fa-calendar-plus"></i> Nueva Cita
            </button>
        </c:if>
    </div>

    <%-- TICKETS DE CITAS ──────────────────────────────────── --%>
    <c:choose>
        <c:when test="${empty citas}">
            <div class="empty-state">
                <i class="fa fa-calendar-xmark"></i>
                <p>No tienes citas registradas aún.<br>¡Agenda tu primera consulta!</p>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach items="${citas}" var="c" varStatus="loop">
<div class="ticket-card" data-cita-id="${c.id}" style="--i: ${loop.index}">

                    <%-- CABECERA VERDE ─────────────────────────── --%>
                    <div class="ticket-head">
                        <p class="ticket-brand">Salud Solidaria · Cita #${c.id}</p>
                        <p class="ticket-doctor">Dr(a). ${c.medicoNombre}</p>
                        <p class="ticket-spec">Medicina General</p>
                        <p class="ticket-dni">DNI: ${c.dniPaciente} &nbsp;·&nbsp; ${c.pacienteNombre}</p>

                        <%-- BADGE DE ESTADO ───────────────────── --%>
                        <c:choose>
                            <c:when test="${c.estado == 'PENDIENTE'}">
                                <div class="estado-badge pendiente">
                                    <div class="pulse-dot"></div>
                                    PENDIENTE
                                </div>
                            </c:when>
                            <c:when test="${c.estado == 'ATENDIDO'}">
                                <div class="estado-badge atendido">
                                    <i class="fa fa-circle-check" style="font-size:10px"></i>
                                    ATENDIDO
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="estado-badge cancelado">
                                    <i class="fa fa-circle-xmark" style="font-size:10px"></i>
                                    CANCELADO
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <%-- LÍNEA DE PUNTOS (tear) ─────────────────── --%>
                    <div class="ticket-tear">
                        <div class="tear-circle"></div>
                        <div class="tear-line"></div>
                        <div class="tear-circle"></div>
                    </div>

                    <%-- CUERPO DEL TICKET ──────────────────────── --%>
                    <div class="ticket-body">

                        <%-- PROGRESO DE ESTADO ──────────────────── --%>
<%-- PROGRESO DE ESTADO ──────────────────── --%>
<div class="progress-wrap">
    <div class="progress-bar-bg">
        <div class="progress-bar-fill"
             style="width: ${c.estado == 'PENDIENTE' ? '33%' : (c.estado == 'ATENDIDO' ? '100%' : '10%')}">
        </div>
    </div>
    <div class="progress-steps">
        <span class="active">Pendiente</span>
        <span class="${c.estado == 'ATENDIDO' ? 'active' : ''}">En atención</span>
        <span class="${c.estado == 'ATENDIDO' ? 'active' : ''}">Atendido</span>
    </div>
</div>
                        <%-- PILLS FECHA Y HORA ──────────────────── --%>
                        <div class="info-pills">
                            <div class="pill">
                                <i class="fa fa-calendar-days"></i>
                                ${c.fecha}
                            </div>
                            <div class="pill">
                                <i class="fa fa-clock"></i>
                                ${c.hora}
                            </div>
                        </div>

                        <%-- INFO GRID ───────────────────────────── --%>
                        <div class="info-grid">
                            <div class="info-item">
                                <label>Médico tratante</label>
                                <p>Dr(a). ${c.medicoNombre}</p>
                            </div>
                            <div class="info-item">
                                <label>DNI del paciente</label>
                                <p>${c.dniPaciente}</p>
                            </div>
                            <div class="info-item">
                                <label>Paciente</label>
                                <p>${c.pacienteNombre}</p>
                            </div>
                            <div class="info-item">
                                <label>N.° de cita</label>
                                <p>#${c.id}</p>
                            </div>
                        </div>

                        <%-- OBSERVACIÓN ─────────────────────────── --%>
                        <c:if test="${not empty c.observacion}">
                            <div class="obs-box">
                                <label>Descripción / Síntomas</label>
                                <p>${c.observacion}</p>
                            </div>
                        </c:if>

                       <%-- PIE DEL TICKET ──────────────────────── --%>
<div class="ticket-footer">
    <p class="ticket-id">Cita <span>#${c.id}</span> · Salud Solidaria</p>

    <%-- Botón Atendido: solo si PENDIENTE --%>
    <c:if test="${c.estado == 'PENDIENTE'}">
        <button type="button" class="btn-atender-cita"
                onclick="solicitarConfirmacion(${c.id}, '¿Marcar esta cita como ATENDIDA?', 'citas', 'atender')">
            <i class="fa fa-circle-check"></i> Atendido
        </button>
    </c:if>

    <%-- Botón Cancelar: visible en PENDIENTE y ATENDIDO, oculto solo en CANCELADO --%>
    <c:if test="${c.estado != 'CANCELADO'}">
        <button type="button" class="btn-cancelar-cita"
                onclick="solicitarConfirmacion(${c.id}, '¿Estás seguro de que deseas cancelar esta cita?', 'citas', 'eliminar')">
            <i class="fa fa-calendar-xmark"></i> Cancelar cita
        </button>
    </c:if>
</div>

                    </div><%-- /ticket-body --%>
                </div><%-- /ticket-card --%>
            </c:forEach>
        </c:otherwise>
    </c:choose>

    <%-- HISTORIAL RECIENTE ─────────────────────────────────── --%>
    <p class="section-label" style="margin-bottom:.75rem; margin-top:.5rem">Historial de citas</p>
    <div class="historial-card">
        <c:choose>
            <c:when test="${empty citas}">
                <div class="empty-state" style="padding:2rem">
                    <p>Sin historial disponible.</p>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach items="${citas}" var="c">
                    <div class="historial-row">
                        <div class="historial-info">
                            <p>Consulta con Dr(a). ${c.medicoNombre}</p>
                            <small>${c.fecha} &nbsp;·&nbsp; <i class="fa fa-clock" style="font-size:10px"></i> ${c.hora}</small>
                        </div>
                        <span class="badge ${c.estado == 'ATENDIDO' ? 'atendido' : (c.estado == 'PENDIENTE' ? 'pendiente' : 'cancelado')}">
                            ${c.estado}
                        </span>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>

</div><%-- /main-container --%>


<%-- ═══════════════════════════════════════════════════════════
     MODAL: REGISTRAR / EDITAR CITA
════════════════════════════════════════════════════════════ --%>
<c:set var="edit" value="${not empty citaEditar}" />
<div id="modalCita" class="modal-overlay" style="${edit ? 'display:flex;' : 'display:none;'}">
    <div class="modal-box">
        <div class="modal-header">
            <h3><i class="fa fa-calendar-plus"></i> ${edit ? 'Editar Cita' : 'Agendar Nueva Cita'}</h3>
            <button type="button" class="close-modal" onclick="cerrarModal('modalCita')">&times;</button>
        </div>

        <form action="citas" method="post" id="formCita">
            <input type="hidden" name="accion"      value="${edit ? 'editar' : 'registrar'}">
            <c:if test="${edit}">
                <input type="hidden" name="id" value="${citaEditar.id}">
            </c:if>
            <input type="hidden" name="pacienteId" id="inputPacienteId" value="${citaEditar.pacienteId}">
            <input type="hidden" name="fecha"      id="inputFecha"      value="${citaEditar.fecha}">
            <input type="hidden" name="hora"       id="inputHora"       value="${citaEditar.hora}">

            <div class="grid-2">
                <div>
                    <label class="form-label">DNI del Paciente</label>
                    <div style="display:flex;gap:6px;">
                        <input type="text" id="dniPaciente" name="dni"
                               value="${citaEditar.dniPaciente}"
                               placeholder="Ingresa DNI" required class="form-input">
                        <button type="button" class="search-btn" onclick="buscarPaciente()">
                            <i class="fa fa-search"></i>
                        </button>
                    </div>
                    <small id="feedbackPaciente" style="color:#00897b;font-weight:600;display:block;margin-top:5px;font-size:12px;">
                        <c:out value="${edit ? citaEditar.pacienteNombre : ''}" />
                    </small>

                    <label class="form-label">Médico Especialista</label>
                    <select name="medicoId" id="selectMedico" onchange="cargarDias()" required class="form-select">
                        <option value="">Seleccione un médico...</option>
                        <c:forEach items="${medicos}" var="m">
                            <option value="${m.id}" ${edit && citaEditar.medicoId == m.id ? 'selected' : ''}>
                                Dr(a). ${m.apellidos}
                            </option>
                        </c:forEach>
                    </select>

                    <label class="form-label">Día de Atención</label>
                    <select id="selectDia" onchange="cargarHoras()" required class="form-select">
                        <option value="">Seleccione médico primero...</option>
                    </select>

                    <label class="form-label">Horario Disponible</label>
                    <select id="selectHora" required class="form-select">
                        <option value="">Seleccione un día primero...</option>
                    </select>
                </div>

                <div>
                    <label class="form-label">Estado de la Cita</label>
                    <input type="text" value="PENDIENTE" readonly class="form-input">
                    <input type="hidden" name="estado" value="PENDIENTE">

                    <label class="form-label">Describa su situación médica</label>
                    <textarea name="observacion" rows="7"
                              placeholder="Detalle sus síntomas o motivo de consulta..."
                              required class="form-textarea" style="margin-top:4px">${citaEditar.observacion}</textarea>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-secondary-modal" onclick="cerrarModal('modalCita')">Cancelar</button>
                <button type="submit" class="btn-primary">
                    <i class="fa fa-save"></i> Guardar Cita
                </button>
            </div>
        </form>
    </div>
</div>


<%-- ═══════════════════════════════════════════════════════════
     MODAL: CONFIRMAR ACCIÓN (CANCELAR CITA)
════════════════════════════════════════════════════════════ --%>
<div id="modalConfirmarAccion" class="modal-overlay" style="display:none;">
    <div class="modal-box" style="max-width:400px;text-align:center;border-top:4px solid #e53e3e;">
        <div style="color:#e53e3e;font-size:48px;margin-bottom:1rem;">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>
        <h3 style="font-family:'Playfair Display',serif;color:#1a2e1a;font-size:20px;margin-bottom:.5rem;">¿Confirmar acción?</h3>
        <p id="textoConfirmacionAccion" style="color:#7a9e7a;font-size:14px;margin:12px 0 24px;line-height:1.6;"></p>
        <div style="display:flex;gap:10px;justify-content:center;">
            <button type="button" class="btn-secondary-modal" onclick="cerrarModal('modalConfirmarAccion')">No, volver</button>
            <button type="button" id="btnConfirmarFinal" class="btn-danger">Sí, confirmar</button>
        </div>
    </div>
</div>


<%-- ═══════════════════════════════════════════════════════════
     POPUP: CITA ACEPTADA — pegar justo antes de </body> en citas.jsp
     (después del modal de confirmar cancelación)
════════════════════════════════════════════════════════════ --%>

<div id="popupCitaAceptada" style="display:none;">
    <div class="popup-cita-box">

        <%-- Icono check --%>
        <div class="popup-check-wrap">
            <i class="fa fa-circle-check"></i>
        </div>

        <%-- Título --%>
        <p class="popup-titulo">¡Cita aceptada!</p>
        <p class="popup-subtitulo">
            Su cita fue registrada correctamente.<br>
            El médico le atenderá en la sala:
        </p>

        <%-- Número de sala (lo llena el JS) --%>
        <div class="popup-sala-wrap">
            <div>
                <span class="popup-sala-label">Sala asignada</span>
                <span class="popup-sala-numero" id="popupSalaNumero">#---</span>
            </div>
            <i class="fa fa-door-open" style="font-size:28px; color:rgba(255,255,255,.35);"></i>
        </div>

        <%-- Mensaje de espera --%>
        <p class="popup-gracias">
            <i class="fa fa-clock" style="color:#00897b; margin-right:5px;"></i>
            <strong>¡Gracias por su espera!</strong><br>
            Por favor preséntese en recepción con su DNI<br>y el número de su cita.
        </p>

        <%-- Botón cerrar --%>
        <button type="button" class="popup-btn-cerrar" onclick="cerrarPopupCita()">
            <i class="fa fa-check"></i> Entendido
        </button>

        <%-- Barra de auto-cierre (8 s) --%>
        <div class="popup-autoclose-bar"></div>

    </div>
</div>




<jsp:include page="/views/components/footer.jsp" />

<script src="${pageContext.request.contextPath}/assets/js/citas.js"></script>

<c:if test="${edit}">
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            abrirModal('modalCita');
            cargarDias();
        });
    </script>
</c:if>

</body>
</html>
