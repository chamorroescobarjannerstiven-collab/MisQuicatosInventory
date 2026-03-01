package com.quicatos.model;

public class Producto {
    private String codigo;
    private String nombre;
    private String categoria;
    private int cantidad;
    private double precio;

    // Constructor
    public Producto(String codigo, String nombre, String categoria, int cantidad, double precio) {
        this.codigo = codigo;
        this.nombre = nombre;
        this.categoria = categoria;
        this.cantidad = cantidad;
        this.precio = precio;
    }

    // Getters para que el JSP pueda leer los datos
    public String getCodigo() { return codigo; }
    public String getNombre() { return nombre; }
    public String getCategoria() { return categoria; }
    public int getCantidad() { return cantidad; }
    public double getPrecio() { return precio; }
}