<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="P1_T4_DAO_Oracle.*"%>
<%@page import="P1_T4_Model.*"%>

<%
    int codi_producte =
        Integer.parseInt(
            request.getParameter("codi_producte")
        );

    DAO_Producte_Oracle dao_producto =
        new DAO_Producte_Oracle();

    DAO_Item_Oracle dao_item =
        new DAO_Item_Oracle();

    DAO_FormacioProducte dao_formacio =
        new DAO_FormacioProducte();

    DAO_Component_Oracle dao_component =
        new DAO_Component_Oracle();

    Producte producto =
        dao_producto.get_producto(codi_producte);

    Item item =
        dao_item.get_item(
            producto.getcodi_producte()
        );

    List<Formacio_producte> componentes =
        dao_formacio.get_formacio_producte_by_producto(
            codi_producte
        );
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Visualizar Producto</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #F4F8FB;
            margin: 0;
            padding: 0;
            color: #012030;
        }

        h1 {
            color: #BDD5DB;
            text-align: center;
            font-size: 2.5rem;
        }

        h3 {
            color: #00679B;
            text-align: center;
        }

        .container {
            width: 90%;
            margin: 20px auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: white;
        }

        table th,
        table td {
            padding: 12px;
            border: 1px solid #DDD;
        }

        table th {
            background-color: #BDD5DB;
            color: #012030;
        }

        .acciones {
            text-align: center;
            margin-top: 20px;
        }

        a {
            color: #0094DF;
            text-decoration: none;
            padding: 10px;
        }

        a:hover {
            text-decoration: underline;
        }

        img {
            max-width: 200px;
            border-radius: 5px;
        }
    </style>

</head>

<body>

<div class="container">

    <h1>Visualizar Producto</h1>

    <div style="text-align:center;">
        <img
            width="150px"
            src="ImagenServlet?id=<%= item.getcodi_item() %>" />
    </div>
    
    <table>

        <tr>
            <th>ID</th>
            <td><%= item.getcodi_item() %></td>
        </tr>

        <tr>
            <th>Nombre</th>
            <td><%= item.getnom_item() %></td>
        </tr>

        <tr>
            <th>Descripción</th>
            <td><%= item.getdescripcio() %></td>
        </tr>

        <tr>
            <th>Stock</th>
            <td><%= item.getstock() %></td>
        </tr>

    </table>

    <h3>Componentes del Producto</h3>

    <table>

        <tr>
            <th>ID Componente</th>
            <th>Nombre</th>
            <th>Cantidad</th>
        </tr>

        <%
            for(Formacio_producte fp : componentes){

                Component comp =
                    dao_component.get_component(
                        fp.getCodi_item()
                    );

                Item itemComp =
                    dao_item.get_item(
                        comp.getcodi_component()
                    );
        %>

        <tr>

            <td>
                <%= comp.getcodi_component() %>
            </td>

            <td>
                <%= itemComp.getnom_item() %>
            </td>

            <td>
                <%= fp.getQuantitat() %>
            </td>

        </tr>

        <%
            }
        %>

    </table>

    <h3>Vista Árbol del Producto</h3>

    <div style="
        background:white;
        padding:20px;
        border:1px solid #DDD;
        border-radius:5px;
        margin-top:20px;">

        <strong>
            <%= item.getnom_item() %>
        </strong>

        <ul>

            <%
                for(Formacio_producte fp : componentes){

                    Component comp =
                        dao_component.get_component(
                            fp.getCodi_item()
                        );

                    Item itemComp =
                        dao_item.get_item(
                            comp.getcodi_component()
                        );
            %>

                <li>
                    <%= itemComp.getnom_item() %>
                    (x<%= fp.getQuantitat() %>)
                </li>

            <%
                }
            %>

        </ul>

    </div>
        
    <div class="acciones">

        <a href="productos.jsp">
            Volver
        </a>

    </div>

</div>

</body>
</html>