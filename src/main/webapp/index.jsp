<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.dao.*" %>
<%
    request.setAttribute("titulo", "Inicio - Sistema SENA - Servlets");
    
    // Obtener estadísticas
    ProgramaDAO programaDAO = new ProgramaDAO();
    FichaDAO fichaDAO = new FichaDAO();
    AprendizDAO aprendizDAO = new AprendizDAO();
    
    int totalProgramas = programaDAO.listar().size();
    int totalFichas = fichaDAO.listar().size();
    int totalAprendices = aprendizDAO.listar().size();
%>
<jsp:include page="views/includes/header.jsp" />
<jsp:include page="views/includes/navbar.jsp" />

<div class="container">
    <!-- Hero Section -->
    <div class="row mb-5">
        <div class="col-12">
            <div class="p-5 text-center bg-light rounded-3 shadow">
                <i class="bi bi-mortarboard-fill text-success" style="font-size: 4rem;"></i>
                <h1 class="display-4 fw-bold text-success">Sistema de Gestión SENA</h1>
                <p class="lead text-muted">
                    Plataforma integral para la administración de programas, fichas y aprendices
                </p>
            </div>
        </div>
    </div>

    <!-- Estadísticas -->
    <div class="row mb-5">
        <div class="col-md-4 mb-3">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-book-fill text-primary" style="font-size: 3rem;"></i>
                    <h3 class="mt-3 mb-2"><%= totalProgramas %></h3>
                    <p class="text-muted mb-0">Programas de Formación</p>
                </div>
                <div class="card-footer bg-transparent border-0 text-center">
                    <a href="<%= request.getContextPath() %>/programas" class="btn btn-sm btn-sena">
                        <i class="bi bi-eye"></i> Ver Programas
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-3">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-calendar-check-fill text-success" style="font-size: 3rem;"></i>
                    <h3 class="mt-3 mb-2"><%= totalFichas %></h3>
                    <p class="text-muted mb-0">Fichas Activas</p>
                </div>
                <div class="card-footer bg-transparent border-0 text-center">
                    <a href="<%= request.getContextPath() %>/fichas" class="btn btn-sm btn-sena">
                        <i class="bi bi-eye"></i> Ver Fichas
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-3">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-people-fill text-warning" style="font-size: 3rem;"></i>
                    <h3 class="mt-3 mb-2"><%= totalAprendices %></h3>
                    <p class="text-muted mb-0">Aprendices Registrados</p>
                </div>
                <div class="card-footer bg-transparent border-0 text-center">
                    <a href="<%= request.getContextPath() %>/aprendices" class="btn btn-sm btn-sena">
                        <i class="bi bi-eye"></i> Ver Aprendices
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Accesos Rápidos -->
    <div class="row mb-5">
        <div class="col-12">
            <h3 class="mb-4"><i class="bi bi-lightning-fill text-warning"></i> Accesos Rápidos</h3>
        </div>
        
        <div class="col-md-4 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title">
                        <i class="bi bi-plus-circle-fill text-success"></i> Nuevo Programa
                    </h5>
                    <p class="card-text text-muted">Registrar un nuevo programa de formación</p>
                    <a href="<%= request.getContextPath() %>/views/programas/crear.jsp" class="btn btn-outline-success btn-sm">
                        <i class="bi bi-arrow-right"></i> Crear Programa
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title">
                        <i class="bi bi-plus-circle-fill text-success"></i> Nueva Ficha
                    </h5>
                    <p class="card-text text-muted">Crear una nueva ficha de formación</p>
                    <a href="<%= request.getContextPath() %>/views/fichas/crear.jsp" class="btn btn-outline-success btn-sm">
                        <i class="bi bi-arrow-right"></i> Crear Ficha
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title">
                        <i class="bi bi-plus-circle-fill text-success"></i> Nuevo Aprendiz
                    </h5>
                    <p class="card-text text-muted">Registrar un nuevo aprendiz</p>
                    <a href="<%= request.getContextPath() %>/views/aprendices/crear.jsp" class="btn btn-outline-success btn-sm">
                        <i class="bi bi-arrow-right"></i> Registrar Aprendiz
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Información -->
    <div class="row">
        <div class="col-12">
            <div class="alert alert-info border-0 shadow-sm">
                <h5 class="alert-heading"><i class="bi bi-info-circle-fill"></i> Acerca del Sistema</h5>
                <p class="mb-0">
                    Este sistema permite gestionar de manera eficiente los programas de formación, 
                    fichas de aprendizaje y registro de aprendices del SENA. Utilice el menú superior 
                    para navegar entre las diferentes secciones.
                </p>
            </div>
        </div>
    </div>
</div>

<jsp:include page="views/includes/footer.jsp" />
