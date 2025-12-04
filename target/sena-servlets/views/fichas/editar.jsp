<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.model.*, java.util.*, java.text.SimpleDateFormat" %>
<%
    request.setAttribute("titulo", "Editar Ficha - Sistema SENA");
    Ficha ficha = (Ficha) request.getAttribute("ficha");
    List<Programa> programas = (List<Programa>) request.getAttribute("programas");
    if (ficha == null || programas == null) {
        response.sendRedirect(request.getContextPath() + "/fichas");
        return;
    }
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
%>
<jsp:include page="../includes/header.jsp" />
<jsp:include page="../includes/navbar.jsp" />

<div class="container">
    <div class="row mb-4">
        <div class="col-12">
            <h2><i class="bi bi-pencil text-warning"></i> Editar Ficha de Formación</h2>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/">Inicio</a></li>
                    <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/fichas">Fichas</a></li>
                    <li class="breadcrumb-item active">Editar</li>
                </ol>
            </nav>
        </div>
    </div>

    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card shadow-sm">
                <div class="card-header card-header-sena">
                    <h5 class="mb-0"><i class="bi bi-file-earmark-text"></i> Datos de la Ficha</h5>
                </div>
                <div class="card-body">
                    <form action="<%= request.getContextPath() %>/fichas?action=update" method="post">
                        <input type="hidden" name="accion" value="editar">
                        <input type="hidden" name="id" value="<%= ficha.getId() %>">
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Número de Ficha <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="numeroFicha" 
                                       value="<%= ficha.getNumeroFicha() %>"
                                       required maxlength="20">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Jornada <span class="text-danger">*</span></label>
                                <select class="form-select" name="jornada" required>
                                    <option value="DIURNA" <%= "DIURNA".equals(ficha.getJornada()) ? "selected" : "" %>>DIURNA</option>
                                    <option value="NOCTURNA" <%= "NOCTURNA".equals(ficha.getJornada()) ? "selected" : "" %>>NOCTURNA</option>
                                    <option value="MIXTA" <%= "MIXTA".equals(ficha.getJornada()) ? "selected" : "" %>>MIXTA</option>
                                    <option value="VIRTUAL" <%= "VIRTUAL".equals(ficha.getJornada()) ? "selected" : "" %>>VIRTUAL</option>
                                </select>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Programa de Formación <span class="text-danger">*</span></label>
                            <select class="form-select" name="programaId" required>
                                <% for (Programa p : programas) { 
                                    if ("ACTIVO".equals(p.getEstado())) {
                                %>
                                <option value="<%= p.getId() %>" <%= p.getId() == ficha.getProgramaId() ? "selected" : "" %>>
                                    <%= p.getCodigo() %> - <%= p.getNombre() %>
                                </option>
                                <% 
                                    }
                                } %>
                            </select>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Fecha de Inicio <span class="text-danger">*</span></label>
                                <input type="date" class="form-control" name="fechaInicio" 
                                       value="<%= sdf.format(ficha.getFechaInicio()) %>" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Fecha de Fin <span class="text-danger">*</span></label>
                                <input type="date" class="form-control" name="fechaFin" 
                                       value="<%= sdf.format(ficha.getFechaFin()) %>" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Estado <span class="text-danger">*</span></label>
                            <select class="form-select" name="estado" required>
                                <option value="ACTIVA" <%= "ACTIVA".equals(ficha.getEstado()) ? "selected" : "" %>>ACTIVA</option>
                                <option value="INACTIVA" <%= "INACTIVA".equals(ficha.getEstado()) ? "selected" : "" %>>INACTIVA</option>
                                <option value="FINALIZADA" <%= "FINALIZADA".equals(ficha.getEstado()) ? "selected" : "" %>>FINALIZADA</option>
                            </select>
                        </div>

                        <hr class="my-4">

                        <div class="d-flex justify-content-between">
                            <a href="<%= request.getContextPath() %>/fichas" class="btn btn-secondary">
                                <i class="bi bi-arrow-left"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-warning">
                                <i class="bi bi-save"></i> Actualizar Ficha
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp" />
