<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    request.setAttribute("titulo", "Nuevo Programa - Sistema SENA");
%>
<jsp:include page="../includes/header.jsp" />
<jsp:include page="../includes/navbar.jsp" />

<div class="container">
    <!-- Título -->
    <div class="row mb-4">
        <div class="col-12">
            <h2><i class="bi bi-plus-circle text-success"></i> Nuevo Programa de Formación</h2>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/">Inicio</a></li>
                    <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/programas">Programas</a></li>
                    <li class="breadcrumb-item active">Nuevo</li>
                </ol>
            </nav>
        </div>
    </div>

    <!-- Formulario -->
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card shadow-sm">
                <div class="card-header card-header-sena">
                    <h5 class="mb-0"><i class="bi bi-file-earmark-text"></i> Datos del Programa</h5>
                </div>
                <div class="card-body">
                    <form action="<%= request.getContextPath() %>/programas?action=create" method="post">
                        <input type="hidden" name="accion" value="crear">
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Código <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="codigo" 
                                       placeholder="Ej: TEC-001" required maxlength="20">
                                <small class="text-muted">Código único del programa</small>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Nivel <span class="text-danger">*</span></label>
                                <select class="form-select" name="nivel" required>
                                    <option value="">Seleccione...</option>
                                    <option value="TÉCNICO">TÉCNICO</option>
                                    <option value="TECNÓLOGO">TECNÓLOGO</option>
                                    <option value="ESPECIALIZACIÓN">ESPECIALIZACIÓN</option>
                                </select>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Nombre del Programa <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="nombre" 
                                   placeholder="Ej: Análisis y Desarrollo de Software" 
                                   required maxlength="200">
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Duración (meses) <span class="text-danger">*</span></label>
                                <input type="number" class="form-control" name="duracion" 
                                       placeholder="Ej: 24" required min="1" max="60">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Estado <span class="text-danger">*</span></label>
                                <select class="form-select" name="estado" required>
                                    <option value="ACTIVO" selected>ACTIVO</option>
                                    <option value="INACTIVO">INACTIVO</option>
                                </select>
                            </div>
                        </div>

                        <hr class="my-4">

                        <div class="d-flex justify-content-between">
                            <a href="<%= request.getContextPath() %>/programas" class="btn btn-secondary">
                                <i class="bi bi-arrow-left"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-success">
                                <i class="bi bi-save"></i> Guardar Programa
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Información adicional -->
            <div class="alert alert-info mt-3 border-0">
                <i class="bi bi-info-circle"></i> 
                <strong>Nota:</strong> Todos los campos marcados con (*) son obligatorios.
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp" />
