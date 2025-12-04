<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.model.*, java.util.*" %>
<%
    request.setAttribute("titulo", "Nueva Ficha - Sistema SENA");
    List<Programa> programas = (List<Programa>) request.getAttribute("programas");
    if (programas == null) programas = new ArrayList<>();
%>
<jsp:include page="../includes/header.jsp" />
<jsp:include page="../includes/navbar.jsp" />

<div class="container">
    <!-- Título -->
    <div class="row mb-4">
        <div class="col-12">
            <h2><i class="bi bi-plus-circle text-success"></i> Nueva Ficha de Formación</h2>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/">Inicio</a></li>
                    <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/fichas">Fichas</a></li>
                    <li class="breadcrumb-item active">Nueva</li>
                </ol>
            </nav>
        </div>
    </div>

    <!-- Formulario -->
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card shadow-sm">
                <div class="card-header card-header-sena">
                    <h5 class="mb-0"><i class="bi bi-file-earmark-text"></i> Datos de la Ficha</h5>
                </div>
                <div class="card-body">
                    <form action="<%= request.getContextPath() %>/fichas?action=create" method="post">
                        <input type="hidden" name="accion" value="crear">
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Número de Ficha <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="numeroFicha" 
                                       placeholder="Ej: 2530001" required maxlength="20">
                                <small class="text-muted">Número único de la ficha</small>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Jornada <span class="text-danger">*</span></label>
                                <select class="form-select" name="jornada" required>
                                    <option value="">Seleccione...</option>
                                    <option value="DIURNA">DIURNA</option>
                                    <option value="NOCTURNA">NOCTURNA</option>
                                    <option value="MIXTA">MIXTA</option>
                                    <option value="VIRTUAL">VIRTUAL</option>
                                </select>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Programa de Formación <span class="text-danger">*</span></label>
                            <select class="form-select" name="programaId" required>
                                <option value="">Seleccione un programa...</option>
                                <% for (Programa p : programas) { 
                                    if ("ACTIVO".equals(p.getEstado())) {
                                %>
                                <option value="<%= p.getId() %>">
                                    <%= p.getCodigo() %> - <%= p.getNombre() %> (<%= p.getNivel() %>)
                                </option>
                                <% 
                                    }
                                } %>
                            </select>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Fecha de Inicio <span class="text-danger">*</span></label>
                                <input type="date" class="form-control" name="fechaInicio" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Fecha de Fin <span class="text-danger">*</span></label>
                                <input type="date" class="form-control" name="fechaFin" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Estado <span class="text-danger">*</span></label>
                            <select class="form-select" name="estado" required>
                                <option value="ACTIVA" selected>ACTIVA</option>
                                <option value="INACTIVA">INACTIVA</option>
                                <option value="FINALIZADA">FINALIZADA</option>
                            </select>
                        </div>

                        <hr class="my-4">

                        <div class="d-flex justify-content-between">
                            <a href="<%= request.getContextPath() %>/fichas" class="btn btn-secondary">
                                <i class="bi bi-arrow-left"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-success">
                                <i class="bi bi-save"></i> Guardar Ficha
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Información adicional -->
            <div class="alert alert-info mt-3 border-0">
                <i class="bi bi-info-circle"></i> 
                <strong>Nota:</strong> La fecha de fin debe ser posterior a la fecha de inicio.
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp" />
