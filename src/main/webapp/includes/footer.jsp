</main>

<footer class="bg-custom-dark text-white text-center py-4 mt-auto">
    <div class="container">
        <p class="mb-0">
            &copy; 2026 BikeShop - Guillermo Labara. Aplicación Web (AA2).
        </p>
    </div>
</footer>

<!-- Bootstrap 5 JS Bundle with Popper -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<!-- Script global para el auto-ocultado de alertas -->
<script>
    document.addEventListener("DOMContentLoaded", function() {
        const alerts = document.querySelectorAll('.alert-dismissible');
        alerts.forEach(function(alert) {
            setTimeout(function() {
                var bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            }, 5000); // 5 segundos
        });
    });
</script>
</body>
</html>
