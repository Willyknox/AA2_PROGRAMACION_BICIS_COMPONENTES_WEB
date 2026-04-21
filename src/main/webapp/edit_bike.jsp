<%@ page import="com.bikeshop.dao.Database" %>
<%@ page import="com.bikeshop.dao.BikeDao" %>
<%@ page import="com.bikeshop.model.Bike" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/header.jsp" %>
<%
    if (!"admin".equals(role)) {
        response.sendRedirect("bikes.jsp");
        return;
    }
    
    int id = Integer.parseInt(request.getParameter("id"));
    Bike bike = null;
    
    try {
        Database.connect();
        BikeDao bikeDao = Database.jdbi.onDemand(BikeDao.class);
        bike = bikeDao.getById(id);
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        Database.close();
    }
    
    if (bike == null) {
        response.sendRedirect("bikes.jsp?error=notfound");
        return;
    }
%>

<div class="row justify-content-center">
    <div class="col-md-10">
        <div class="card mt-4">
            <div class="card-header bg-warning">
                <h4 class="mb-0">Editar Bicicleta</h4>
            </div>
            <div class="card-body p-4">
                <form action="edit-bike" method="post" enctype="multipart/form-data" class="needs-validation">
                    <input type="hidden" name="id" value="<%= bike.getId() %>">
                    <input type="hidden" name="currentImage" value="<%= bike.getImage() %>">
                    
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="model" class="form-label fw-bold">Modelo *</label>
                            <input type="text" class="form-control" id="model" name="model" value="<%= bike.getModel() %>" required>
                        </div>
                        <div class="col-md-6">
                            <label for="brand" class="form-label fw-bold">Marca *</label>
                            <input type="text" class="form-control" id="brand" name="brand" value="<%= bike.getBrand() %>" required>
                        </div>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-md-4">
                            <label for="price" class="form-label fw-bold">Precio (€) *</label>
                            <input type="number" step="0.01" min="0" class="form-control" id="price" name="price" value="<%= bike.getPrice() %>" required>
                        </div>
                        <div class="col-md-4">
                            <label for="tireInches" class="form-label fw-bold">Pulgadas Rueda *</label>
                            <input type="number" class="form-control" id="tireInches" name="tireInches" value="<%= bike.getTireInches() %>" required>
                        </div>
                        <div class="col-md-4">
                            <label for="launchDate" class="form-label fw-bold">Lanzamiento</label>
                            <input type="date" class="form-control" id="launchDate" name="launchDate" value="<%= bike.getLaunchDate() %>">
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold">Imagen Actual</label><br>
                        <% if (bike.getImage() != null && !bike.getImage().isEmpty()) { %>
                            <img src="images/<%= bike.getImage() %>" class="img-thumbnail mb-2" style="max-height: 150px;">
                        <% } else { %>
                            <span class="text-muted">No tiene</span>
                        <% } %>
                        <br>
                        <label for="image" class="form-label fw-bold mt-2">Sustituir Imagen (Opcional)</label>
                        <input class="form-control" type="file" id="image" name="image" accept="image/*">
                    </div>
                    
                    <div class="mb-3">
                        <label for="description" class="form-label fw-bold">Descripción</label>
                        <textarea class="form-control" id="description" name="description" rows="3"><%= bike.getDescription() != null ? bike.getDescription() : "" %></textarea>
                    </div>
                    
                    <div class="form-check form-switch mb-4">
                        <input class="form-check-input" type="checkbox" role="switch" id="ebike" name="ebike" <%= bike.isEbike() ? "checked" : "" %>>
                        <label class="form-check-label" for="ebike">Es Eléctrica (E-Bike)</label>
                    </div>
                    
                    <div class="d-flex justify-content-between">
                        <a href="bikes.jsp" class="btn btn-secondary">Cancelar</a>
                        <button type="submit" class="btn btn-warning">Actualizar Bicicleta</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
