<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.model.*, java.util.*" %>
<%
    request.setAttribute("titulo", "Editar Aprendiz - Sistema SENA");
    Aprendiz aprendiz = (Aprendiz) request.getAttribute("aprendiz");
    List<Ficha> fichas = (List<Ficha>) request.getAttribute("fichas");
    if (aprendiz == null || fichas == null) {
        response.sendRedirect(request.getContextPath() + "/aprendices");
        return;
    }
%>
<jsp:include page="../includes/header.jsp" />
<jsp:include page="../includes/navbar.jsp" />

<div class="container">
    <div class="row mb-4">
        <div class="col-12">
            <h2><i class="bi bi-pencil text-warning"></i> Editar Aprendiz</h2>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/">Inicio</a></li>
                    <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/aprendices">Aprendices</a></li>
                    <li class="breadcrumb-item active">Editar</li>
                </ol>
            </nav>
        </div>
    </div>

    <div class="row justify-content-center">
        <div class="col-lg-10">
            <div class="card shadow-sm">
                <div class="card-header card-header-sena">
                    <h5 class="mb-0"><i class="bi bi-person-vcard"></i> Datos del Aprendiz</h5>
                </div>
                <div class="card-body">
                    <form action="<%= request.getContextPath() %>/aprendices?action=update" method="post">
                        <input type="hidden" name="accion" value="editar">
                        <input type="hidden" name="id" value="<%= aprendiz.getId() %>">
                        
                        <h6 class="text-muted mb-3"><i class="bi bi-person"></i> Información Personal</h6>
                        
                        <div class="row">
                            <div class="col-md-3 mb-3">
                                <label class="form-label">Tipo Documento <span class="text-danger">*</span></label>
                                <select class="form-select" name="tipoDocumento" required>
                                    <option value="CC" <%= "CC".equals(aprendiz.getTipoDocumento()) ? "selected" : "" %>>CC - Cédula</option>
                                    <option value="TI" <%= "TI".equals(aprendiz.getTipoDocumento()) ? "selected" : "" %>>TI - Tarjeta Identidad</option>
                                    <option value="CE" <%= "CE".equals(aprendiz.getTipoDocumento()) ? "selected" : "" %>>CE - Cédula Extranjería</option>
                                    <option value="PA" <%= "PA".equals(aprendiz.getTipoDocumento()) ? "selected" : "" %>>PA - Pasaporte</option>
                                </select>
                            </div>

                            <div class="col-md-3 mb-3">
                                <label class="form-label">Número Documento <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="numeroDocumento" 
                                       value="<%= aprendiz.getNumeroDocumento() %>"
                                       required maxlength="20">
                            </div>

                            <div class="col-md-3 mb-3">
                                <label class="form-label">Nombres <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="nombres" 
                                       value="<%= aprendiz.getNombres() %>"
                                       required maxlength="100">
                            </div>

                            <div class="col-md-3 mb-3">
                                <label class="form-label">Apellidos <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="apellidos" 
                                       value="<%= aprendiz.getApellidos() %>"
                                       required maxlength="100">
                            </div>
                        </div>

                        <hr class="my-3">
                        <h6 class="text-muted mb-3"><i class="bi bi-telephone"></i> Información de Contacto</h6>

                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <label class="form-label">Email <span class="text-danger">*</span></label>
                                <input type="email" class="form-control" name="email" 
                                       value="<%= aprendiz.getEmail() %>"
                                       required maxlength="100">
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">Teléfono</label>
                                <input type="tel" class="form-control" name="telefono" 
                                       value="<%= aprendiz.getTelefono() != null ? aprendiz.getTelefono() : "" %>"
                                       maxlength="20">
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">Estado <span class="text-danger">*</span></label>
                                <select class="form-select" name="estado" required>
                                    <option value="ACTIVO" <%= "ACTIVO".equals(aprendiz.getEstado()) ? "selected" : "" %>>ACTIVO</option>
                                    <option value="INACTIVO" <%= "INACTIVO".equals(aprendiz.getEstado()) ? "selected" : "" %>>INACTIVO</option>
                                    <option value="RETIRADO" <%= "RETIRADO".equals(aprendiz.getEstado()) ? "selected" : "" %>>RETIRADO</option>
                                </select>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Dirección</label>
                            <input type="text" class="form-control" name="direccion" 
                                   value="<%= aprendiz.getDireccion() != null ? aprendiz.getDireccion() : "" %>"
                                   maxlength="200">
                        </div>

                        <hr class="my-3">
                        <h6 class="text-muted mb-3"><i class="bi bi-calendar-check"></i> Información Académica</h6>

                        <div class="mb-3">
                            <label class="form-label">Ficha de Formación <span class="text-danger">*</span></label>
                            <select class="form-select" name="fichaId" required>
                                <% for (Ficha f : fichas) { 
                                    if ("ACTIVA".equals(f.getEstado())) {
                                %>
                                <option value="<%= f.getId() %>" <%= f.getId() == aprendiz.getFichaId() ? "selected" : "" %>>
                                    <%= f.getNumeroFicha() %> - <%= f.getProgramaNombre() %>
                                </option>
                                <% 
                                    }
                                } %>
                            </select>
                        </div>

                        <hr class="my-4">

                        <div class="d-flex justify-content-between">
                            <a href="<%= request.getContextPath() %>/aprendices" class="btn btn-secondary">
                                <i class="bi bi-arrow-left"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-warning">
                                <i class="bi bi-save"></i> Actualizar Aprendiz
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp" />
