<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/header.jsp" %>
<%
    if (!"admin".equals(role)) {
        response.sendRedirect("bikes.jsp");
        return;
    }
%>

<div class="row justify-content-center">
    <div class="col-md-10">
        <div class="card mt-4">
            <div class="card-header bg-dark text-white">
                <h4 class="mb-0">Añadir Nueva Bicicleta</h4>
            </div>
            <div class="card-body p-4">
                <form action="add-bike" method="post" enctype="multipart/form-data" class="needs-validation">
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="model" class="form-label fw-bold">Modelo *</label>
                            <input type="text" class="form-control" id="model" name="model" required>
                        </div>
                        <div class="col-md-6">
                            <label for="brand" class="form-label fw-bold">Marca *</label>
                            <input type="text" class="form-control" id="brand" name="brand" required>
                        </div>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-md-4">
                            <label for="price" class="form-label fw-bold">Precio (€) *</label>
                            <input type="number" step="0.01" min="0" class="form-control" id="price" name="price" required>
                        </div>
                        <div class="col-md-4">
                            <label for="tireInches" class="form-label fw-bold">Pulgadas Rueda *</label>
                            <input type="number" class="form-control" id="tireInches" name="tireInches" value="29" required>
                        </div>
                        <div class="col-md-4">
                            <label for="launchDate" class="form-label fw-bold">Lanzamiento</label>
                            <input type="date" class="form-control" id="launchDate" name="launchDate">
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="image" class="form-label fw-bold">Imagen (Opcional)</label>
                        <input class="form-control" type="file" id="image" name="image" accept="image/*">
                        <div class="form-text">Formatos aceptados: JPG, PNG.</div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="description" class="form-label fw-bold">Descripción</label>
                        <textarea class="form-control" id="description" name="description" rows="3"></textarea>
                    </div>
                    
                    <div class="form-check form-switch mb-4">
                        <input class="form-check-input" type="checkbox" role="switch" id="ebike" name="ebike">
                        <label class="form-check-label" for="ebike">Es Eléctrica (E-Bike)</label>
                    </div>
                    
                    <div class="d-flex justify-content-between">
                        <a href="bikes.jsp" class="btn btn-secondary">Cancelar</a>
                        <button type="submit" class="btn btn-primary">Guardar Bicicleta</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
