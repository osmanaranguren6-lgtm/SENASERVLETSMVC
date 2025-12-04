<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.model.*, java.util.*" %>
<%
    request.setAttribute("titulo", "Nuevo Aprendiz - Sistema SENA");
    List<Ficha> fichas = (List<Ficha>) request.getAttribute("fichas");
    if (fichas == null) fichas = new ArrayList<>();
%>
<jsp:include page="../includes/header.jsp" />
<jsp:include page="../includes/navbar.jsp" />

<div class="container">
    <div class="row mb-4">
        <div class="col-12">
            <h2><i class="bi bi-plus-circle text-success"></i> Nuevo Aprendiz</h2>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/">Inicio</a></li>
                    <li class="breadcrumb-item"><a href="<%= request.getContextPath() %>/aprendices">Aprendices</a></li>
                    <li class="breadcrumb-item active">Nuevo</li>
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
                    <form action="<%= request.getContextPath() %>/aprendices?action=create" method="post">
                        <input type="hidden" name="accion" value="crear">
                        
                        <h6 class="text-muted mb-3"><i class="bi bi-person"></i> Información Personal</h6>
                        
                        <div class="row">
                            <div class="col-md-3 mb-3">
                                <label class="form-label">Tipo Documento <span class="text-danger">*</span></label>
                                <select class="form-select" name="tipoDocumento" required>
                                    <option value="">Seleccione...</option>
                                    <option value="CC">CC - Cédula</option>
                                    <option value="TI">TI - Tarjeta Identidad</option>
                                    <option value="CE">CE - Cédula Extranjería</option>
                                    <option value="PA">PA - Pasaporte</option>
                                </select>
                            </div>

                            <div class="col-md-3 mb-3">
                                <label class="form-label">Número Documento <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="numeroDocumento" 
                                       placeholder="123456789" required maxlength="20">
                            </div>

                            <div class="col-md-3 mb-3">
                                <label class="form-label">Nombres <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="nombres" 
                                       placeholder="Juan Carlos" required maxlength="100">
                            </div>

                            <div class="col-md-3 mb-3">
                                <label class="form-label">Apellidos <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="apellidos" 
                                       placeholder="Pérez Gómez" required maxlength="100">
                            </div>
                        </div>

                        <hr class="my-3">
                        <h6 class="text-muted mb-3"><i class="bi bi-telephone"></i> Información de Contacto</h6>

                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <label class="form-label">Email <span class="text-danger">*</span></label>
                                <input type="email" class="form-control" name="email" 
                                       placeholder="ejemplo@mail.com" required maxlength="100">
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">Teléfono</label>
                                <input type="tel" class="form-control" name="telefono" 
                                       placeholder="3101234567" maxlength="20">
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">Estado <span class="text-danger">*</span></label>
                                <select class="form-select" name="estado" required>
                                    <option value="ACTIVO" selected>ACTIVO</option>
                                    <option value="INACTIVO">INACTIVO</option>
                                    <option value="RETIRADO">RETIRADO</option>
                                </select>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Dirección</label>
                            <input type="text" class="form-control" name="direccion" 
                                   placeholder="Calle 123 # 45-67" maxlength="200">
                        </div>

                        <hr class="my-3">
                        <h6 class="text-muted mb-3"><i class="bi bi-calendar-check"></i> Información Académica</h6>

                        <div class="mb-3">
                            <label class="form-label">Ficha de Formación <span class="text-danger">*</span></label>
                            <select class="form-select" name="fichaId" required>
                                <option value="">Seleccione una ficha...</option>
                                <% for (Ficha f : fichas) { 
                                    if ("ACTIVA".equals(f.getEstado())) {
                                %>
                                <option value="<%= f.getId() %>">
                                    <%= f.getNumeroFicha() %> - <%= f.getProgramaNombre() %> (<%= f.getJornada() %>)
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
                            <button type="submit" class="btn btn-success">
                                <i class="bi bi-save"></i> Guardar Aprendiz
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <div class="alert alert-info mt-3 border-0">
                <i class="bi bi-info-circle"></i> 
                <strong>Nota:</strong> El número de documento debe ser único en el sistema.
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp" />
