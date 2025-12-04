package sena.model;

import java.sql.Timestamp;

/**
 * Clase modelo para Programa de Formación
 */
public class Programa {
    private int id;
    private String codigo;
    private String nombre;
    private String nivel;
    private int duracion;
    private String estado;
    private Timestamp fechaCreacion;

    // Constructor vacío
    public Programa() {
    }

    // Constructor con parámetros
    public Programa(String codigo, String nombre, String nivel, int duracion) {
        this.codigo = codigo;
        this.nombre = nombre;
        this.nivel = nivel;
        this.duracion = duracion;
        this.estado = "ACTIVO";
    }

    // Getters y Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getCodigo() {
        return codigo;
    }

    public void setCodigo(String codigo) {
        this.codigo = codigo;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getNivel() {
        return nivel;
    }

    public void setNivel(String nivel) {
        this.nivel = nivel;
    }

    public int getDuracion() {
        return duracion;
    }

    public void setDuracion(int duracion) {
        this.duracion = duracion;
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
        return "Programa{" +
                "id=" + id +
                ", codigo='" + codigo + '\'' +
                ", nombre='" + nombre + '\'' +
                ", nivel='" + nivel + '\'' +
                ", duracion=" + duracion +
                ", estado='" + estado + '\'' +
                '}';
    }
}
