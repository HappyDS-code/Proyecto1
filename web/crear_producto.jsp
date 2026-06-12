<%@page import="java.util.List"%>
<%@page import="P1_T4_DAO_Oracle.*"%>
<%@page import="P1_T4_Model.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    DAO_Component_Oracle dao_component = new DAO_Component_Oracle();
    DAO_Item_Oracle dao_item = new DAO_Item_Oracle();

    List<Component> l_componentes = dao_component.get_components();

    if(
        request.getParameter("nombre") != null
        && request.getParameter("descripcion") != null
        && request.getParameter("stock") != null){

        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        int stock = Integer.parseInt(request.getParameter("stock"));

        DAO_Producte_Oracle dao_producto = new DAO_Producte_Oracle();
        DAO_FormacioProducte dao_formacio = new DAO_FormacioProducte();

        boolean item_creado =
            dao_item.afegir_item(
                new Item(
                    descripcion,
                    'S',
                    null,
                    nombre,
                    stock
                )
            );

        if(item_creado){

            Item item =
                dao_item.get_item_by_nombre(nombre);

            boolean producto_creado =
                dao_producto.anadir_producto(
                    new Producte(
                        item.getcodi_item()
                    )
                );

            if(producto_creado){

                String[] componentes =
                    request.getParameterValues("componentes[]");

                if(componentes != null){

                    for(String idComponente : componentes){

                        int cantidad =
                            Integer.parseInt(
                                request.getParameter(
                                    "cantidad_" + idComponente
                                )
                            );

                        dao_formacio.insertar_formacio(
                            new Formacio_producte(
                                Integer.parseInt(idComponente),
                                item.getcodi_item(),
                                cantidad
                            )
                        );
                    }
                }

                response.sendRedirect("productos.jsp");
                return;
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Crear Producto</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f4f7;
            margin: 0;
            padding: 0;
        }

        header {
            background-color: #1e3a5f;
            color: white;
            padding: 15px 30px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        header img {
            height: 50px;
        }

        .container {
            max-width: 1000px;
            margin: 30px auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        h1, h3 {
            color: #1e3a5f;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input, select {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        table th {
            background-color: #1e3a5f;
            color: white;
            padding: 10px;
        }

        table td {
            border: 1px solid #ddd;
            padding: 10px;
        }

        .acciones {
            margin-top: 20px;
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .btn-volver {
            color: #1e3a5f;
            text-decoration: underline;
        }
    </style>
</head>

<body>

<header>
    <a href="productos.jsp"><img src="img/logo.png" /></a>
    <h2>Gestión de Productos</h2>
</header>

<div class="container">

    <h1>Crear Producto</h1>

    <form method="post">

        <label>Nombre</label>
        <input type="text" name="nombre" required>

        <label>Descripción</label>
        <input type="text" name="descripcion" required>

        <label>Stock</label>
        <input type="number" name="stock" min="0" required>

        <h3>Componentes</h3>

        <table>

            <tr>
                <th>Componente</th>
                <th>Cantidad</th>
                <th>Añadir</th>
            </tr>

            <%
                for(Component comp : l_componentes){

                    Item itemComp =
                        dao_item.get_item(
                            comp.getcodi_component()
                        );
            %>

            <tr>

                <td>
                    <%= itemComp.getnom_item() %>
                </td>

                <td>
                    <input
                        type="number"
                        min="1"
                        value="1"
                        name="cantidad_<%= comp.getcodi_component() %>">
                </td>

                <td>
                    <input
                        type="checkbox"
                        name="componentes[]"
                        value="<%= comp.getcodi_component() %>">
                </td>

            </tr>

            <%
                }
            %>

        </table>

        <div class="acciones">

            <input
                type="submit"
                name="crear_producto"
                value="Crear Producto">

            <a href="productos.jsp"
               class="btn-volver">
                Volver
            </a>

        </div>

    </form>

</div>

</body>
</html>