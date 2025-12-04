<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.model.*, java.util.*" %>
<%
    request.setAttribute("titulo", "Aprendices - Sistema SENA");
    List<Aprendiz> aprendices = (List<Aprendiz>) request.getAttribute("aprendices");
    String buscar = (String) request.getAttribute("buscar");
    if (buscar == null) buscar = request.getParameter("buscar");
    if (aprendices == null) aprendices = new ArrayList<>();
%>
<jsp:include page="../includes/header.jsp" />
<jsp:include page="../includes/navbar.jsp" />

<div class="container">
    <!-- Mensajes -->
    <% 
    String mensaje = (String) session.getAttribute("mensaje");
    String tipoMensaje = (String) session.getAttribute("tipoMensaje");
    if (mensaje != null) {
        session.removeAttribute("mensaje");
        session.removeAttribute("tipoMensaje");
    %>
    <div class="alert alert-<%= tipoMensaje %> alert-dismissible fade show" role="alert">
        <i class="bi <%= "success".equals(tipoMensaje) ? "bi-check-circle-fill" : "bi-exclamation-triangle-fill" %>"></i>
        <%= mensaje %>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <% } %>

    <!-- Título y Botón Nuevo -->
    <div class="row mb-4">
        <div class="col-md-8">
            <h2><i class="bi bi-people-fill text-warning"></i> Gestión de Aprendices</h2>
            <p class="text-muted">Administración de aprendices SENA</p>
        </div>
        <div class="col-md-4 text-end">
            <a href="<%= request.getContextPath() %>/aprendices?action=new" class="btn btn-sena">
                <i class="bi bi-plus-circle"></i> Nuevo Aprendiz
            </a>
        </div>
    </div>

    <!-- Buscador -->
    <div class="row mb-3">
        <div class="col-md-6">
            <form action="<%= request.getContextPath() %>/aprendices" method="get" class="input-group">
                <input type="hidden" name="action" value="search">
                <input type="text" class="form-control" name="buscar" 
                       placeholder="Buscar por nombre, apellido o documento..." 
                       value="<%= buscar != null ? buscar : "" %>">
                <button class="btn btn-outline-secondary" type="submit">
                    <i class="bi bi-search"></i> Buscar
                </button>
                <% if (buscar != null && !buscar.trim().isEmpty()) { %>
                <a href="<%= request.getContextPath() %>/aprendices" class="btn btn-outline-danger">
                    <i class="bi bi-x-circle"></i> Limpiar
                </a>
                <% } %>
            </form>
        </div>
        <div class="col-md-6 text-end">
            <span class="text-muted">Total: <strong><%= aprendices.size() %></strong> aprendiz(es)</span>
        </div>
    </div>

    <!-- Tabla de Aprendices -->
    <div class="card shadow-sm">
        <div class="card-header card-header-sena">
            <h5 class="mb-0"><i class="bi bi-list"></i> Lista de Aprendices</h5>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Documento</th>
                            <th>Nombre Completo</th>
                            <th>Email</th>
                            <th>Teléfono</th>
                            <th>Ficha</th>
                            <th>Estado</th>
                            <th class="text-center">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (aprendices.isEmpty()) { %>
                        <tr>
                            <td colspan="7" class="text-center py-4 text-muted">
                                <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                No hay aprendices registrados
                            </td>
                        </tr>
                        <% } else { 
                            for (Aprendiz a : aprendices) { 
                        %>
                        <tr>
                            <td>
                                <strong><%= a.getTipoDocumento() %></strong><br>
                                <small><%= a.getNumeroDocumento() %></small>
                            </td>
                            <td><%= a.getNombreCompleto() %></td>
                            <td><small><%= a.getEmail() %></small></td>
                            <td><%= a.getTelefono() != null ? a.getTelefono() : "-" %></td>
                            <td><span class="badge bg-info"><%= a.getFichaNumero() %></span></td>
                            <td>
                                <% if ("ACTIVO".equals(a.getEstado())) { %>
                                <span class="badge badge-activo">ACTIVO</span>
                                <% } else { %>
                                <span class="badge badge-inactivo">INACTIVO</span>
                                <% } %>
                            </td>
                            <td class="text-center">
                                <a href="<%= request.getContextPath() %>/aprendices?action=edit&id=<%= a.getId() %>" 
                                   class="btn btn-sm btn-warning" 
                                   title="Editar">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <a href="<%= request.getContextPath() %>/aprendices?action=delete&id=<%= a.getId() %>" 
                                   class="btn btn-sm btn-danger" 
                                   onclick="return confirmarEliminacion('¿Eliminar a <%= a.getNombreCompleto() %>?')"
                                   title="Eliminar">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </td>
                        </tr>
                        <% 
                            } 
                        } 
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp" />
