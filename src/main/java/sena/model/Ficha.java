package sena.model;

import java.sql.Date;
import java.sql.Timestamp;

/**
 * Clase modelo para Ficha de Formación
 */
public class Ficha {
    private int id;
    private String numeroFicha;
    private int programaId;
    private String programaNombre; // Para mostrar el nombre del programa
    private Date fechaInicio;
    private Date fechaFin;
    private String jornada;
    private String estado;
    private Timestamp fechaCreacion;

    // Constructor vacío
    public Ficha() {
    }

    // Constructor con parámetros
    public Ficha(String numeroFicha, int programaId, Date fechaInicio, Date fechaFin, String jornada) {
        this.numeroFicha = numeroFicha;
        this.programaId = programaId;
        this.fechaInicio = fechaInicio;
        this.fechaFin = fechaFin;
        this.jornada = jornada;
        this.estado = "ACTIVA";
    }

    // Getters y Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNumeroFicha() {
        return numeroFicha;
    }

    public void setNumeroFicha(String numeroFicha) {
        this.numeroFicha = numeroFicha;
    }

    public int getProgramaId() {
        return programaId;
    }

    public void setProgramaId(int programaId) {
        this.programaId = programaId;
    }

    public String getProgramaNombre() {
        return programaNombre;
    }

    public void setProgramaNombre(String programaNombre) {
        this.programaNombre = programaNombre;
    }

    public Date getFechaInicio() {
        return fechaInicio;
    }

    public void setFechaInicio(Date fechaInicio) {
        this.fechaInicio = fechaInicio;
    }

    public Date getFechaFin() {
        return fechaFin;
    }

    public void setFechaFin(Date fechaFin) {
        this.fechaFin = fechaFin;
    }

    public String getJornada() {
        return jornada;
    }

    public void setJornada(String jornada) {
        this.jornada = jornada;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public Timestamp getFechaCreacion() {
        return fechaCreacion;
    }

    public void setFechaCreacion(Timestamp fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }

    @Override
    public String toString() {
        return "Ficha{" +
                "id=" + id +
                ", numeroFicha='" + numeroFicha + '\'' +
                ", programaId=" + programaId +
                ", fechaInicio=" + fechaInicio +
                ", fechaFin=" + fechaFin +
                ", jornada='" + jornada + '\'' +
                ", estado='" + estado + '\'' +
                '}';
    }
}
