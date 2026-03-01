package com.quicatos.controller;

import com.quicatos.model.Producto;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet(name = "InventarioServlet", urlPatterns = {"/InventarioServlet"})
public class InventarioServlet extends HttpServlet {

    // Usamos doPost porque el formulario envía datos por POST
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Capturar datos del formulario
        String cod = request.getParameter("txtCodigo");
        String nom = request.getParameter("txtNombre");
        String cat = request.getParameter("selCategoria");
        int cant = Integer.parseInt(request.getParameter("txtCantidad"));
        double pre = Double.parseDouble(request.getParameter("txtPrecio"));

        // 2. Crear instancia del modelo
        Producto prod = new Producto(cod, nom, cat, cant, pre);

        // 3. Pasar el objeto a la vista (request scope)
        request.setAttribute("item", prod);
        
        // 4. Redirigir al JSP de confirmación
        request.getRequestDispatcher("confirmacion.jsp").forward(request, response);
    }
    
    // Método GET por si alguien accede directamente a la URL
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.jsp");
    }
}