<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="views/includes/header.jsp" />
<jsp:include page="views/includes/navbar.jsp" />
<div class="container">
    <div class="text-center py-5">
        <i class="bi bi-exclamation-triangle-fill text-warning" style="font-size:4rem;"></i>
        <h1 class="mt-3">404 - Página no encontrada</h1>
        <p class="text-muted">La página solicitada no existe o fue movida.</p>
        <a href="<%= request.getContextPath() %>/" class="btn btn-sena">
            <i class="bi bi-house"></i> Ir al Inicio
        </a>
    </div>
</div>
<jsp:include page="views/includes/footer.jsp" />
