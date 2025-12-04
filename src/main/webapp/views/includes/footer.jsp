<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- Footer -->
<footer class="footer-sena py-4 mt-5">
    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <h5><i class="bi bi-mortarboard-fill"></i> Sistema de Gestión SENA</h5>
                <p class="mb-0">Servicio Nacional de Aprendizaje</p>
                <p><small>© 2025 - Todos los derechos reservados</small></p>
            </div>
            <div class="col-md-6 text-md-end">
                <p class="mb-1"><i class="bi bi-telephone-fill"></i> +57 (601) 5461500</p>
                <p class="mb-1"><i class="bi bi-envelope-fill"></i> info@sena.edu.co</p>
                <p><i class="bi bi-geo-alt-fill"></i> Bogotá, Colombia</p>
            </div>
        </div>
    </div>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- Custom JavaScript -->
<script>
    // Confirmación para eliminar
    function confirmarEliminacion(mensaje) {
        return confirm(mensaje || '¿Está seguro de que desea eliminar este registro?');
    }
    
    // Mostrar mensajes con auto-hide
    document.addEventListener('DOMContentLoaded', function() {
        const alerts = document.querySelectorAll('.alert-dismissible');
        alerts.forEach(function(alert) {
            setTimeout(function() {
                const bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            }, 5000);
        });
    });
</script>
</body>
</html>
