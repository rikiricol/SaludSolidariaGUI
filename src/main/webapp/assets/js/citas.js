console.log("citas.js cargado");

let disponibilidadDinamica = {};

// ================= MODAL =================
function abrirModal(id) {
    const modal = document.getElementById(id);
    if (modal) modal.style.display = 'flex';
}

function cerrarModal(id) {
    const modal = document.getElementById(id);
    if (modal) modal.style.display = 'none';
}

// ================= COMBOS DINÁMICOS =================
function cargarDias() {
    const medicoId = document.getElementById("selectMedico").value;
    const comboDia = document.getElementById("selectDia");
    const comboHora = document.getElementById("selectHora");
    const inputFecha = document.getElementById("inputFecha");

    comboDia.innerHTML = '<option value="">-- Seleccione un día --</option>';
    comboHora.innerHTML = '<option value="">-- Seleccione un día primero --</option>';
    comboHora.disabled = true;
    if (inputFecha) inputFecha.value = "";

    if (!medicoId) { comboDia.disabled = true; return; }

    comboDia.disabled = false;
    disponibilidadDinamica[medicoId] = {};
    const nombresDias = ["Domingo","Lunes","Martes","Miércoles","Jueves","Viernes","Sábado"];

    for (let i = 1; i <= 7; i++) {
        let fecha = new Date();
        fecha.setDate(fecha.getDate() + i);
        let fechaISO = fecha.toISOString().split('T')[0];
        let diaNombre = nombresDias[fecha.getDay()];
        let diaFormateado = diaNombre + " " + String(fecha.getDate()).padStart(2,'0') + "/" + String(fecha.getMonth()+1).padStart(2,'0');

        let horasBase = (i % 2 === 0) ?
            [{value:"09:00:00",text:"09:00 AM - 10:00 AM"},{value:"15:00:00",text:"03:00 PM - 04:00 PM"}] :
            [{value:"08:00:00",text:"08:00 AM - 09:00 AM"},{value:"11:00:00",text:"11:00 AM - 12:00 PM"}];

        disponibilidadDinamica[medicoId][fechaISO] = { nombre: diaFormateado, horas: horasBase };

        let option = document.createElement("option");
        option.value = fechaISO;
        option.textContent = diaFormateado;
        comboDia.appendChild(option);
    }
}

function cargarHoras() {
    const medicoId = document.getElementById("selectMedico").value;
    const diaSeleccionado = document.getElementById("selectDia").value;
    const comboHora = document.getElementById("selectHora");
    const inputFecha = document.getElementById("inputFecha");
    const inputHora = document.getElementById("inputHora");

    if (inputFecha) inputFecha.value = diaSeleccionado;
    comboHora.innerHTML = '<option value="">-- Seleccione una hora --</option>';

    if (!diaSeleccionado) { comboHora.disabled = true; return; }

    comboHora.disabled = false;
    if (disponibilidadDinamica[medicoId] && disponibilidadDinamica[medicoId][diaSeleccionado]) {
        disponibilidadDinamica[medicoId][diaSeleccionado].horas.forEach(item => {
            let option = document.createElement("option");
            option.value = item.value;
            option.textContent = item.text;
            comboHora.appendChild(option);
        });
    }

    comboHora.onchange = function() { if (inputHora) inputHora.value = this.value; };
}

// ================= BUSCAR PACIENTE =================
function buscarPaciente() {
    const dniInput = document.getElementById('dniPaciente');
    const inputOculto = document.getElementById('inputPacienteId');
    const feedback = document.getElementById('feedbackPaciente');

    if (!dniInput || dniInput.value.length < 8) { alert("Ingrese un DNI válido"); return; }

    feedback.innerText = "Buscando...";
    fetch("pacientes?accion=buscarDni&dni=" + dniInput.value)
        .then(res => res.json())
        .then(data => {
            if (data && data.id) {
                inputOculto.value = data.id;
                feedback.innerText = "✓ Paciente: " + data.nombre;
                feedback.style.color = "#00695c";
            } else {
                alert("El DNI no está registrado.");
                inputOculto.value = "";
                feedback.innerText = "No registrado";
            }
        });
}

// ================= CONFIRMACIÓN =================
function solicitarConfirmacion(id, mensaje, controlador, accion) {
    document.getElementById('textoConfirmacionAccion').innerText = mensaje;
    const btn = document.getElementById('btnConfirmarFinal');
    btn.onclick = function() {
        window.location.href = controlador + '?accion=' + accion + '&id=' + id;
    };
    abrirModal('modalConfirmarAccion');
}

// ================= POPUP CITA =================
function generarSala() {
    return '#' + Math.floor(Math.random() * (200 - 100 + 1) + 100);
}

function mostrarPopupCitaAceptada() {
    const sala   = generarSala();
    const popup  = document.getElementById('popupCitaAceptada');
    const salaEl = document.getElementById('popupSalaNumero');
    if (!popup) return;
    if (salaEl) salaEl.textContent = sala;
    popup.style.display = 'flex';
    setTimeout(cerrarPopupCita, 8000);
}

function cerrarPopupCita() {
    const popup = document.getElementById('popupCitaAceptada');
    if (!popup) return;
    popup.classList.add('popup-saliendo');
    setTimeout(function() {
        popup.style.display = 'none';
        popup.classList.remove('popup-saliendo');
    }, 300);
}

// ================= INIT =================
// ================= INIT =================
document.addEventListener('DOMContentLoaded', function() {
    const params = new URLSearchParams(window.location.search);

    if (params.get('msg') === 'registrado') {
        history.replaceState({}, '', 'citas');
        const citaId = params.get('citaId');
        setTimeout(function() {
            iniciarAnimacionYAtender(citaId);
        }, 0);
    }

    if (params.get('msg') === 'atendido') {
        history.replaceState({}, '', 'citas');
        mostrarPopupCitaAceptada();
    }
});

// ================= ANIMACIÓN + GUARDAR ATENDIDO =================
function iniciarAnimacionYAtender(citaId) {
    // Buscar tarjeta por data-cita-id
    let tarjeta = document.querySelector('.ticket-card[data-cita-id="' + citaId + '"]');
    if (!tarjeta) {
        const badgeEl = document.querySelector('.ticket-card .estado-badge.pendiente');
        if (badgeEl) tarjeta = badgeEl.closest('.ticket-card');
    }

    // Si no encontró tarjeta, reintentar en el siguiente frame
    if (!tarjeta) {
        requestAnimationFrame(function() { iniciarAnimacionYAtender(citaId); });
        return;
    }

    // Ocultar botón Atendido INMEDIATAMENTE
    const btnAtender = tarjeta.querySelector('.btn-atender-cita');
    if (btnAtender) btnAtender.style.display = 'none';

    const fill  = tarjeta.querySelector('.progress-bar-fill');
    const spans = tarjeta.querySelectorAll('.progress-steps span');
    const badge = tarjeta.querySelector('.estado-badge');

    if (fill) { fill.style.transition = 'none'; fill.style.width = '33%'; }

    const DURACION = 10000;
    const inicio = performance.now();
    let yaGuardo = false;

    function tick(now) {
        const progreso = Math.min((now - inicio) / DURACION, 1);
        const pct = 33 + (100 - 33) * progreso;

        if (fill) fill.style.width = pct.toFixed(1) + '%';

        if (spans && spans.length >= 3) {
            if (pct < 66) {
                spans[0].classList.add('active');
                spans[1].classList.remove('active');
                spans[2].classList.remove('active');
                if (badge) {
                    badge.className = 'estado-badge pendiente';
                    badge.innerHTML = '<div class="pulse-dot"></div> PENDIENTE';
                }
            } else if (pct < 100) {
                spans[0].classList.add('active');
                spans[1].classList.add('active');
                spans[2].classList.remove('active');
                if (badge) {
                    badge.className = 'estado-badge en-atencion';
                    badge.innerHTML = '<div class="pulse-dot" style="background:#fbbf24"></div> EN ATENCIÓN';
                }
            } else {
                spans[0].classList.add('active');
                spans[1].classList.add('active');
                spans[2].classList.add('active');
                if (badge) {
                    badge.className = 'estado-badge atendido';
                    badge.innerHTML = '<i class="fa fa-circle-check" style="font-size:10px"></i> ATENDIDO';
                }

                if (!yaGuardo) {
                    yaGuardo = true;

                    // Actualizar historial visualmente
                    const historialRows = document.querySelectorAll('.historial-row');
                    let filaHistorial = null;
                    historialRows.forEach(function(row) {
                        const b = row.querySelector('.badge.pendiente');
                        if (b) filaHistorial = { badge: b };
                    });
                    if (filaHistorial) {
                        filaHistorial.badge.className = 'badge atendido';
                        filaHistorial.badge.textContent = 'ATENDIDO';
                    }

                    // Guardar ATENDIDO en BD
                    fetch('citas?accion=atender&id=' + citaId)
                        .then(function() { mostrarPopupCitaAceptada(); })
                        .catch(function() { mostrarPopupCitaAceptada(); });
                }
                return; // detener loop
            }
        }

        requestAnimationFrame(tick);
    }

    requestAnimationFrame(tick);
}


function confirmarCancelacion(id) {
    const btnConfirmar = document.getElementById('btnConfirmarCancelado');
    if (btnConfirmar) {
        btnConfirmar.href = "donaciones?accion=eliminar&id=" + id;
        abrirModal('modalConfirmarCancelacion');
    }
}