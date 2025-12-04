<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.model.*" %>
<%
    request.setAttribute("titulo", "Editar Programa - Sistema SENA");
    Programa programa = (Programa) request.getAttribute("programa");
    if (programa == null) {
        response.sendRedirect(request.getContextPath() + "/programas");
        return;
    }
%>
<jsp:include page="../includes/header.jsp" />
<jsp:include page="../includes/navbar.jsp" />

<div class="container">
    <!-- Título -->
    <div class="row mb-4">
        <div class="col-12">
            <h2><i class="bi bi-pencil text-warning"></i> Editar Programa de Formación</h2>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/">Inicio</a></li>
                    <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/programas">Programas</a></li>
                    <li class="breadcrumb-item active">Editar</li>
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
                    <form action="<%= request.getContextPath() %>/programas?action=update" method="post">
                        <input type="hidden" name="accion" value="editar">
                        <input type="hidden" name="id" value="<%= programa.getId() %>">
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Código <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="codigo" 
                                       value="<%= programa.getCodigo() %>"
                                       required maxlength="20">
                                <small class="text-muted">Código único del programa</small>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Nivel <span class="text-danger">*</span></label>
                                <select class="form-select" name="nivel" required>
                                    <option value="">Seleccione...</option>
                                    <option value="TÉCNICO" <%= "TÉCNICO".equals(programa.getNivel()) ? "selected" : "" %>>TÉCNICO</option>
                                    <option value="TECNÓLOGO" <%= "TECNÓLOGO".equals(programa.getNivel()) ? "selected" : "" %>>TECNÓLOGO</option>
                                    <option value="ESPECIALIZACIÓN" <%= "ESPECIALIZACIÓN".equals(programa.getNivel()) ? "selected" : "" %>>ESPECIALIZACIÓN</option>
                                </select>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Nombre del Programa <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="nombre" 
                                   value="<%= programa.getNombre() %>"
                                   required maxlength="200">
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Duración (meses) <span class="text-danger">*</span></label>
                                <input type="number" class="form-control" name="duracion" 
                                       value="<%= programa.getDuracion() %>"
                                       required min="1" max="60">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Estado <span class="text-danger">*</span></label>
                                <select class="form-select" name="estado" required>
                                    <option value="ACTIVO" <%= "ACTIVO".equals(programa.getEstado()) ? "selected" : "" %>>ACTIVO</option>
                                    <option value="INACTIVO" <%= "INACTIVO".equals(programa.getEstado()) ? "selected" : "" %>>INACTIVO</option>
                                </select>
                            </div>
                        </div>

                        <hr class="my-4">

                        <div class="d-flex justify-content-between">
                            <a href="<%= request.getContextPath() %>/programas" class="btn btn-secondary">
                                <i class="bi bi-arrow-left"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-warning">
                                <i class="bi bi-save"></i> Actualizar Programa
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp" />
