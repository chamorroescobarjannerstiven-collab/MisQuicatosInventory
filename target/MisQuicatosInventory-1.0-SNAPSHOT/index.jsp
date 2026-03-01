<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Mis Quicatos - Registro</title>
        <style>
            body { font-family: Arial; background-color: #f4f4f4; padding: 50px; }
            .card { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); max-width: 400px; margin: auto; }
            h2 { color: #d35400; text-align: center; }
            input, select { width: 100%; padding: 10px; margin: 10px 0; display: block; box-sizing: border-box; }
            .btn { background: #e67e22; color: white; border: none; cursor: pointer; font-weight: bold; }
        </style>
    </head>
    <body>
        <div class="card">
            <h2>🧸 Registro Mis Quicatos</h2>
            <form action="InventarioServlet" method="POST">
                <input type="text" name="txtCodigo" placeholder="Código del producto" required>
                <input type="text" name="txtNombre" placeholder="Nombre (Ej: Piñata de Burro)" required>
                <select name="selCategoria">
                    <option value="Jugueteria">Juguetería</option>
                    <option value="Piñateria">Piñatería</option>
                </select>
                <input type="number" name="txtCantidad" placeholder="Cantidad en stock" required>
                <input type="number" step="0.01" name="txtPrecio" placeholder="Precio Unitario" required>
                <input type="submit" class="btn" value="Guardar Producto">
            </form>
        </div>
    </body>
</html>