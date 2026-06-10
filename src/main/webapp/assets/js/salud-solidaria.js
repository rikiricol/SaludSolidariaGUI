/**
 * Salud Solidaria - Script Maestro Unificado
 * Autor: Ricardo - Proyecto Salud Integral
 */
console.log("Sistema Maestro Salud Solidaria cargado y listo");

let disponibilidadDinamica = {};
let urlDestinoGlobal = ""; 

// ================= 1. GESTIÓN DE MODALES =================
function abrirModal(id) { 
    const modal = document.getElementById(id);
    if (modal) modal.style.display = 'flex'; 
}

function cerrarModal(id) { 
    const modal = document.getElementById(id);
    if (modal) {
        modal.style.display = 'none'; 
        // Si cerramos un modal de edición, limpiamos la URL para resetear el estado
        if(window.location.search.includes('accion=buscar') || id === 'modalGracias') {
            const currentPath = window.location.pathname;
            window.location.href = currentPath;
        }
    }
}

// ================= 2. LÓGICA DE CITAS MÉDICAS =================
function cargarDias() {
    const medicoId = document.getElementById("selectMedico").value;
    const comboDia = document.getElementById("selectDia");
    const comboHora = document.getElementById("selectHora");
    const inputFecha = document.getElementById("inputFecha");

    comboDia.innerHTML = '<option value="">-- Seleccione un día --</option>';
    comboHora.innerHTML = '<option value="">-- Seleccione un día primero --</option>';
    comboHora.disabled = true;
    if(inputFecha) inputFecha.value = "";

    if (!medicoId) { comboDia.disabled = true; return; }

    comboDia.disabled = false;
    disponibilidadDinamica[medicoId] = {};
    const nombresDias = ["Domingo", "Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sábado"];

    for (let i = 1; i <= 7; i++) {
        let fecha = new Date();
        fecha.setDate(fecha.getDate() + i);
        let fechaISO = fecha.toISOString().split('T')[0];
        let diaNombre = nombresDias[fecha.getDay()];
        let diaFormateado = diaNombre + " " + String(fecha.getDate()).padStart(2, '0') + "/" + String(fecha.getMonth() + 1).padStart(2, '0');

        let horasBase = (i % 2 === 0) ? 
            [{ value: "09:30:00", text: "09:30 AM" }, { value: "15:00:00", text: "03:00 PM" }] : 
            [{ value: "08:30:00", text: "08:30 AM" }, { value: "16:00:00", text: "04:00 PM" }];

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

    if(inputFecha) inputFecha.value = diaSeleccionado;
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

    comboHora.onchange = function() { if(inputHora) inputHora.value = this.value; };
}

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
                alert("DNI no encontrado");
                inputOculto.value = "";
                feedback.innerText = "No registrado";
                feedback.style.color = "red";
            }
        }).catch(err => console.error("Error:", err));
}

// ================= 3. SISTEMA DE CONFIRMACIÓN UNIVERSAL =================
/**
 * Se usa para Citas, Donaciones y cualquier eliminación
 */
function solicitarConfirmacion(id, mensaje, servlet) {
    const modal = document.getElementById('modalConfirmarAccion');
    const textoMensaje = document.getElementById('textoConfirmacionAccion');
    const btnSi = document.getElementById('btnConfirmarFinal');

    if (!modal) return;
    urlDestinoGlobal = servlet + "?accion=eliminar&id=" + id;
    textoMensaje.innerText = mensaje;
    modal.style.display = 'flex';

    btnSi.onclick = function() { window.location.href = urlDestinoGlobal; };
}

window.onload = function() {
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('msg') === 'ok') { abrirModal('modalGracias'); }
};