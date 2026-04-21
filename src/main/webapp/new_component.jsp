<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/header.jsp" %>
<%
    if (!"admin".equals(role)) {
        response.sendRedirect("components.jsp");
        return;
    }
%>

<div class="row justify-content-center">
    <div class="col-md-8">
        <div class="card shadow border-0">
            <div class="card-header bg-custom-dark text-white">
                <h4 class="mb-0"><i class="bi bi-gear"></i> Nuevo Componente</h4>
            </div>
            <div class="card-body p-4">
                <form action="add-component" method="post" class="needs-validation">
                    <div class="row mb-3">
                        <div class="col-md-4">
                            <label for="reference" class="form-label fw-bold">Referencia *</label>
                            <input type="text" class="form-control" id="reference" name="reference" required>
                        </div>
                        <div class="col-md-8">
                            <label for="name" class="form-label fw-bold">Nombre del Componente *</label>
                            <input type="text" class="form-control" id="name" name="name" required>
                        </div>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="category" class="form-label fw-bold">Categoría *</label>
                            <select class="form-select" id="category" name="category" required>
                                <option value="Cambio trasero">Cambio trasero</option>
                                <option value="Desviador del">Desviador del.</option>
                                <option value="Horquilla">Horquilla</option>
                                <option value="Amortiguador">Amortiguador</option>
                                <option value="Ruedas">Ruedas</option>
                                <option value="Frenos">Frenos</option>
                                <option value="Manillar">Manillar</option>
                                <option value="Potencia">Potencia</option>
                                <option value="Sillín">Sillín</option>
                                <option value="Tija">Tija</option>
                                <option value="Neumático">Neumático</option>
                                <option value="Transmisión">Transmisión (Cadena, Cassette)</option>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label for="entryDate" class="form-label fw-bold">Fecha Entrada</label>
                            <input type="date" class="form-control" id="entryDate" name="entryDate">
                        </div>
                    </div>
                    
                    <div class="row mb-4">
                        <div class="col-md-4">
                            <label for="weightGrams" class="form-label fw-bold">Peso (Gramos) *</label>
                            <input type="number" step="0.1" class="form-control" id="weightGrams" name="weightGrams" value="0.0" required>
                        </div>
                        <div class="col-md-4">
                            <label for="price" class="form-label fw-bold">Precio (€) *</label>
                            <input type="number" step="0.01" class="form-control" id="price" name="price" value="0.00" required>
                        </div>
                        <div class="col-md-4 d-flex align-items-end">
                            <div class="form-check form-switch mb-2">
                                <input class="form-check-input" type="checkbox" role="switch" id="compatibleShimano" name="compatibleShimano">
                                <label class="form-check-label fw-bold" for="compatibleShimano">Compatible Shimano</label>
                            </div>
                        </div>
                    </div>
                    
                    <div class="d-flex justify-content-between">
                        <a href="components.jsp" class="btn btn-secondary">Cancelar</a>
                        <button type="submit" class="btn btn-success"><i class="bi bi-save"></i> Guardar Componente</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
