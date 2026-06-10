package models;

public class ApoyoSocial {
    private int id;
    private int pacienteId;
    private String pacienteNombre;
    private String donacionNombre; // Campo unificado para el texto de la donación
    private String fecha;
    private String detalle;
    private String responsable;

    // Métodos para donacionNombre (el que usas ahora)
    public String getDonacionNombre() { 
        return donacionNombre; 
    }
    
    public void setDonacionNombre(String donacionNombre) { 
        this.donacionNombre = donacionNombre; 
    }

    // Métodos estándar
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getPacienteId() {
        return pacienteId;
    }

    public void setPacienteId(int pacienteId) {
        this.pacienteId = pacienteId;
    }

    public String getPacienteNombre() {
        return pacienteNombre;
    }

    public void setPacienteNombre(String pacienteNombre) {
        this.pacienteNombre = pacienteNombre;
    }

    public String getFecha() {
        return fecha;
    }

    public void setFecha(String fecha) {
        this.fecha = fecha;
    }

    public String getDetalle() {
        return detalle;
    }

    public void setDetalle(String detalle) {
        this.detalle = detalle;
    }

    public String getResponsable() {
        return responsable;
    }

    public void setResponsable(String responsable) {
        this.responsable = responsable;
    }
}