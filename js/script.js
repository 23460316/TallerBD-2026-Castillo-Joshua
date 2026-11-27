// Sistema de control de inventario
// Taller de Base de Datos 2026

// Comprobar que la pagina termino de cargar
document.addEventListener("DOMContentLoaded", function () {

    console.log("Sistema de inventario iniciado correctamente");

    const formulario = document.querySelector("form");

    // Validar el formulario
    if (formulario) {
        formulario.addEventListener("submit", function (evento) {

            evento.preventDefault();

            if (!formulario.checkValidity()) {
                formulario.reportValidity();
                return;
            }

            alert("Datos validados correctamente. Conexion pendiente.");
        });
    }

});

// Funcion para limpiar el formulario
function limpiarFormulario() {

    const formulario = document.querySelector("form");

    if (formulario) {
        formulario.reset();
    }

}

// Funcion para buscar productos
function buscarProductos() {

    const buscador = document.getElementById("buscar");

    if (!buscador) {
        return;
    }

    const texto = buscador.value.toLowerCase();
    const filas = document.querySelectorAll("#tablaProductos tr");

    filas.forEach(function (fila) {

        const contenido = fila.textContent.toLowerCase();

        fila.style.display = contenido.includes(texto)
            ? ""
            : "none";

    });

}

// Funcion para confirmar una eliminacion
function eliminarProducto(id) {

    if (confirm("¿Deseas eliminar este producto?")) {
        alert("Producto seleccionado: " + id);
    }

}

// Funcion para seleccionar un producto
function editarProducto(id) {

    alert("Editar producto: " + id);

}