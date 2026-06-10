<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Agendar Cita - Salud Solidaria</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<jsp:include page="/views/components/sidebar.jsp" />
<jsp:include page="/views/components/header.jsp" />

<div class="main-content">
    <div class="card shadow-sm">
        <div class="card-header bg-white">
            <h3><i class="fa fa-calendar-plus"></i> Programar Nueva Cita</h3>
        </div>
        <div class="card-body">
            <form action="citas" method="post">
                <input type="hidden" name="accion" value="registrar">
                
                <div class="grid-2">
                    <div>
                        <label>ID Paciente</label>
                        <input type="text" name="pacienteId" value="${param.pacienteId}" readonly class="form-control">

                        <label>Médico</label>
                        <select name="medicoId" class="form-control" required>
                            <option value="">-- Seleccionar --</option>
                            <c:forEach items="${medicos}" var="m">
                                <option value="${m.id}">Dr(a). ${m.apellidos} (${m.especialidad})</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div>
                        <label>Fecha</label>
                        <input type="date" name="fecha" class="form-control" required>

                        <label>Hora Exacta</label>
                        <input type="time" name="hora" class="form-control" required>
                    </div>
                </div>
                
                <label>Observaciones</label>
                <textarea name="observacion" class="form-control" rows="3"></textarea>

                <div class="action-group mt-3">
                    <button type="submit" class="btn-main">Agendar Ahora</button>
                    <a href="pacientes" class="btn-secondary">Volver</a>
                </div>
            </form>
        </div>
    </div>
</div>
<jsp:include page="/views/components/footer.jsp" />
</body>
</html>