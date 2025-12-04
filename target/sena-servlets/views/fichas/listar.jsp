<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.dao.*, sena.model.*, java.util.*, java.text.SimpleDateFormat" %>
<%
    request.setAttribute("titulo", "Fichas - Sistema SENA");
    List<Ficha> fichas = (List<Ficha>) request.getAttribute("fichas");
    String buscar = (String) request.getAttribute("buscar");
    if (buscar == null) buscar = request.getParameter("buscar");
    if (fichas == null) fichas = new ArrayList<>();
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
    FichaDAO dao = new FichaDAO();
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
            <h2><i class="bi bi-calendar-check-fill text-success"></i> Gestión de Fichas</h2>
            <p class="text-muted">Administración de fichas de formación</p>
        </div>
        <div class="col-md-4 text-end">
            <a href="<%= request.getContextPath() %>/fichas?action=new" class="btn btn-sena">
                <i class="bi bi-plus-circle"></i> Nueva Ficha
            </a>
        </div>
    </div>

    <!-- Buscador -->
    <div class="row mb-3">
        <div class="col-md-6">
            <form action="<%= request.getContextPath() %>/fichas" method="get" class="input-group">
                <input type="hidden" name="action" value="search">
                <input type="text" class="form-control" name="buscar" 
                       placeholder="Buscar por número de ficha o programa..." 
                       value="<%= buscar != null ? buscar : "" %>">
                <button class="btn btn-outline-secondary" type="submit">
                    <i class="bi bi-search"></i> Buscar
                </button>
                <% if (buscar != null && !buscar.trim().isEmpty()) { %>
                <a href="<%= request.getContextPath() %>/fichas" class="btn btn-outline-danger">
                    <i class="bi bi-x-circle"></i> Limpiar
                </a>
                <% } %>
            </form>
        </div>
        <div class="col-md-6 text-end">
            <span class="text-muted">Total: <strong><%= fichas.size() %></strong> ficha(s)</span>
        </div>
    </div>

    <!-- Tabla de Fichas -->
    <div class="card shadow-sm">
        <div class="card-header card-header-sena">
            <h5 class="mb-0"><i class="bi bi-list"></i> Lista de Fichas</h5>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Número Ficha</th>
                            <th>Programa</th>
                            <th>Fecha Inicio</th>
                            <th>Fecha Fin</th>
                            <th>Jornada</th>
                            <th>Aprendices</th>
                            <th>Estado</th>
                            <th class="text-center">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (fichas.isEmpty()) { %>
                        <tr>
                            <td colspan="8" class="text-center py-4 text-muted">
                                <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                No hay fichas registradas
                            </td>
                        </tr>
                        <% } else { 
                            for (Ficha f : fichas) { 
                                int cantAprendices = dao.contarAprendices(f.getId());
                        %>
                        <tr>
                            <td><strong><%= f.getNumeroFicha() %></strong></td>
                            <td><%= f.getProgramaNombre() %></td>
                            <td><%= sdf.format(f.getFechaInicio()) %></td>
                            <td><%= sdf.format(f.getFechaFin()) %></td>
                            <td><span class="badge bg-secondary"><%= f.getJornada() %></span></td>
                            <td>
                                <span class="badge bg-primary"><%= cantAprendices %></span>
                            </td>
                            <td>
                                <% if ("ACTIVA".equals(f.getEstado())) { %>
                                <span class="badge badge-activo">ACTIVA</span>
                                <% } else { %>
                                <span class="badge badge-inactivo">INACTIVA</span>
                                <% } %>
                            </td>
                            <td class="text-center">
                                <a href="<%= request.getContextPath() %>/fichas?action=edit&id=<%= f.getId() %>" 
                                   class="btn btn-sm btn-warning" 
                                   title="Editar">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <a href="<%= request.getContextPath() %>/fichas?action=delete&id=<%= f.getId() %>" 
                                   class="btn btn-sm btn-danger" 
                                   onclick="return confirmarEliminacion('¿Eliminar la ficha <%= f.getNumeroFicha() %>?')"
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
