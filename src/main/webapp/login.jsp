<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Si ya tiene sesion, mandarlo al index
    if (session.getAttribute("username") != null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - BikeShop AA2</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .login-container {
            max-width: 400px;
            margin: auto;
            margin-top: 100px;
        }
    </style>
</head>
<body class="bg-light">

<div class="container login-container">
    <div class="card">
        <div class="card-header text-center p-3">
            <h3 class="mb-0">BikeShop</h3>
            <p class="mb-0 text-muted">Gestión de Tienda Web</p>
        </div>
        <div class="card-body p-4">
            <% 
                String error = request.getParameter("error");
                if (error != null) { 
                    String msg = "Usuario o contraseña incorrectos.";
                    if (error.equals("database")) msg = "Error al conectar con la base de datos.";
            %>
                <div class="alert alert-danger" role="alert">
                    <%= msg %>
                </div>
            <% } %>

            <form action="login" method="post">
                <div class="mb-3">
                    <label for="username" class="form-label">Usuario</label>
                    <input type="text" class="form-control" id="username" name="username" required>
                </div>
                <div class="mb-4">
                    <label for="password" class="form-label">Contraseña</label>
                    <input type="password" class="form-control" id="password" name="password" required>
                </div>
                <button type="submit" class="btn btn-primary w-100 py-2">
                    Entrar
                </button>
            </form>
        </div>
        <div class="card-footer text-center text-muted p-3">
            <small>Guillermo Labara - AA2 Programación (Java 25)</small>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
