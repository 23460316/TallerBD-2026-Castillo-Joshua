<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema de Inventario</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>

    <header>
        <h1>Sistema de Control de Inventario</h1>
        <p>Proyecto Integrador - Taller de Base de Datos 2026</p>
    </header>

    <main class="contenedor">

        <section class="formulario">
            <h2>Registro de productos</h2>

            <form id="formProducto">

                <label for="nombre">Nombre del producto:</label>
                <input type="text" id="nombre" name="nombre" required>

                <label for="categoria">Categoria:</label>
                <select id="categoria" name="id_categoria" required>
                    <option value="">Seleccionar categoria</option>
                </select>

                <label for="precio">Precio:</label>
                <input type="number" id="precio" name="precio"
                       min="0" step="0.01" required>

                <label for="stock">Cantidad en existencia:</label>
                <input type="number" id="stock" name="stock"
                       min="0" required>

                <button type="submit">Guardar producto</button>
                <button type="reset">Limpiar</button>

            </form>
        </section>

        <section class="inventario">

            <h2>Productos registrados</h2>

            <input type="search" id="buscar"
                   placeholder="Buscar producto...">

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Producto</th>
                        <th>Categoria</th>
                        <th>Precio</th>
                        <th>Stock</th>
                        <th>Valor total</th>
                        <th>Acciones</th>
                    </tr>
                </thead>

                <tbody id="tablaProductos">
                </tbody>
            </table>

        </section>

    </main>

    <footer>
        <p>Tecnologico Nacional de Mexico - Campus Colima</p>
        <p>Taller de Base de Datos 2026</p>
    </footer>

    <script src="js/script.js"></script>

</body>
</html>