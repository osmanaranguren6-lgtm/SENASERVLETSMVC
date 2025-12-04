<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="views/includes/header.jsp" />
<jsp:include page="views/includes/navbar.jsp" />
<div class="container">
    <div class="text-center py-5">
        <i class="bi bi-bug-fill text-danger" style="font-size:4rem;"></i>
        <h1 class="mt-3">500 - Error interno</h1>
        <p class="text-muted">Ocurrió un error inesperado. Intente nuevamente más tarde.</p>
        <a href="<%= request.getContextPath() %>/" class="btn btn-sena">
            <i class="bi bi-arrow-left-circle"></i> Volver al Inicio
        </a>
    </div>
</div>
<jsp:include page="views/includes/footer.jsp" />
