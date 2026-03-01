<%@page import="com.quicatos.model.Producto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Confirmación</title>
        <style>
            body { font-family: Arial; text-align: center; padding-top: 50px; }
            .success { color: #27ae60; }
        </style>
    </head>
    <body>
        <%
            // Recuperar el objeto enviado por el Servlet
            Producto p = (Producto) request.getAttribute("item");
        %>
        <h1 class="success">✅ ¡Producto Registrado en Mis Quicatos!</h1>
        <div style="border: 1px solid #ccc; display: inline-block; padding: 20px; text-align: left;">
            <p><strong>Código:</strong> <%= p.getCodigo() %></p>
            <p><strong>Nombre:</strong> <%= p.getNombre() %></p>
            <p><strong>Categoría:</strong> <%= p.getCategoria() %></p>
            <p><strong>Precio Total:</strong> $<%= p.getPrecio() %></p>
        </div>
        <br><br>
        <a href="index.jsp">Registrar otro producto</a>
    </body>
</html>