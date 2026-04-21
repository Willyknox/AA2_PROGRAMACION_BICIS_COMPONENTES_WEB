<%@ page import="com.bikeshop.dao.Database" %>
<%@ page import="com.bikeshop.dao.ComponentDao" %>
<%@ page import="com.bikeshop.model.Component" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/header.jsp" %>
<%
    if (!"admin".equals(role)) {
        response.sendRedirect("components.jsp");
        return;
    }
    
    int id = Integer.parseInt(request.getParameter("id"));
    Component c = null;
    
    try {
        Database.connect();
        ComponentDao dao = Database.jdbi.onDemand(ComponentDao.class);
        c = dao.getById(id);
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        Database.close();
    }
    
    if (c == null) {
        response.sendRedirect("components.jsp?error=notfound");
        return;
    }
%>

<div class="row justify-content-center">
    <div class="col-md-10">
        <div class="card mt-4">
            <div class="card-header bg-warning">
                <h4 class="mb-0">Editar Componente</h4>
            </div>
            <div class="card-body p-4">
                <form action="edit-component" method="post" class="needs-validation">
                    <input type="hidden" name="id" value="<%= c.getId() %>">
                    <div class="row mb-3">
                        <div class="col-md-4">
                            <label for="reference" class="form-label fw-bold">Referencia *</label>
                            <input type="text" class="form-control" id="reference" name="reference" value="<%= c.getReference() %>" required>
                        </div>
                        <div class="col-md-8">
                            <label for="name" class="form-label fw-bold">Nombre del Componente *</label>
                            <input type="text" class="form-control" id="name" name="name" value="<%= c.getName() %>" required>
                        </div>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="category" class="form-label fw-bold">Categoría *</label>
                            <select class="form-select" id="category" name="category" required>
                                <% 
                                    String[] categories = {"Cambio trasero", "Desviador del", "Horquilla", "Amortiguador", "Ruedas", "Frenos", "Manillar", "Potencia", "Sillín", "Tija", "Neumático", "Transmisión"};
                                    for(String cat : categories) {
                                        String selected = cat.equals(c.getCategory()) ? "selected" : "";
                                        out.print("<option value=\"" + cat + "\" " + selected + ">" + cat + "</option>");
                                    }
                                %>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label for="entryDate" class="form-label fw-bold">Fecha Entrada</label>
                            <input type="date" class="form-control" id="entryDate" name="entryDate" value="<%= c.getEntryDate() %>">
                        </div>
                    </div>
                    
                    <div class="row mb-4">
                        <div class="col-md-4">
                            <label for="weightGrams" class="form-label fw-bold">Peso (Gramos) *</label>
                            <input type="number" step="0.1" class="form-control" id="weightGrams" name="weightGrams" value="<%= c.getWeightGrams() %>" required>
                        </div>
                        <div class="col-md-4">
                            <label for="price" class="form-label fw-bold">Precio (€) *</label>
                            <input type="number" step="0.01" class="form-control" id="price" name="price" value="<%= c.getPrice() %>" required>
                        </div>
                        <div class="col-md-4 d-flex align-items-end">
                            <div class="form-check form-switch mb-2">
                                <input class="form-check-input" type="checkbox" role="switch" id="compatibleShimano" name="compatibleShimano" <%= c.isCompatibleShimano() ? "checked" : "" %>>
                                <label class="form-check-label fw-bold" for="compatibleShimano">Compatible Shimano</label>
                            </div>
                        </div>
                    </div>
                    
                    <div class="d-flex justify-content-between">
                        <a href="components.jsp" class="btn btn-secondary">Cancelar</a>
                        <button type="submit" class="btn btn-warning">Actualizar Componente</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
