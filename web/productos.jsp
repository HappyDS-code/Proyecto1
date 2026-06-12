<%-- 
    Document   : principal
    Created on : 1 de des. 2025, 16:25:22
    Author     : Usuari
--%>

<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="P1_T4_DAO_Oracle.*"  %>
<%@page import="P1_T4_Model.*" %>
<%@page import="clases.Usuario" %>

<%
    
    Usuario usuario = (Usuario)session.getAttribute("usuario");

    if(usuario == null){
        response.sendRedirect("index.jsp");
        return;
    }
    
    DAO_Producte_Oracle dao_prod = new DAO_Producte_Oracle();
    DAO_Item_Oracle dao_item = new DAO_Item_Oracle();

    String filtro = request.getParameter("filtro");

    List<Producte> l_prods;

    if(filtro != null && !filtro.trim().isEmpty()){
        l_prods = dao_prod.buscar_productos(filtro);
    }else{
        l_prods = dao_prod.get_productos();
    }    

%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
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
                font-size: 1.5rem;
            }
            a {
                color: #0094DF;
                text-decoration: none;
                margin-right: 20px;
            }
            a:hover {
                text-decoration: underline;
            }
            .header {
                text-align: center;
                margin-bottom: 20px;
            }
            .form-container {
                text-align: center;
                margin-bottom: 20px;
            }
            form {
                background-color: #FFFFFF;
                padding: 1.5rem;
                border-radius: 8px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
                display: inline-block;
            }
            input[type="text"], button {
                padding: 10px;
                margin: 10px;
                border-radius: 4px;
                border: 1px solid #0094DF;
                font-size: 1rem;
                color: #012030;
            }
            button {
                background-color: #00679B;
                color: white;
                cursor: pointer;
                border: none;
            }
            button:hover {
                background-color: #BDD5DB;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                margin: 20px 0;
            }
            table th, table td {
                padding: 12px;
                text-align: left;
                border: 1px solid #DDD;
            }
            table th {
                background-color: #BDD5DB;
                color: #012030;
            }
            table tr:nth-child(even) {
                background-color: #F9FAFB;
            }
            .button-container {
                text-align: center;
            }
            img {
                max-width: 100px;
                border-radius: 5px;
            }
        </style>
    </head>
    <body>
        <div class="header">
            <a href="productos.jsp"><img src="img/logo.png" width="100" /></a>
            <div>
                <a href="#">Productos</a>
                <a href="componentes.jsp">Componentes</a>
                <a href="index.jsp">Cerrar sesión</a>
            </div>
            <h1>Lista de Productos</h1>
        </div>

        <div class="form-container">
            <form name="filtro_prod" action="#" method="get">
                <h3>Buscar Producto</h3>

                <input type="text" name="filtro" value="<%= request.getParameter("filtro") != null ? request.getParameter("filtro") : "" %>"/>

                <button name="filtro_producto">
                    Filtrar
                </button>

                <a href="productos.jsp"
                   style="
                        display:inline-block;
                        padding:10px;
                        background-color:#00679B;
                        color:white;
                        text-decoration:none;
                        border-radius:4px;
                        margin-left:10px;">
                    Quitar filtro
                </a>

            </form>
        </div>

        <table>
            <thead>
                <tr>
                    <th>Foto</th>
                    <th>Nombre</th>
                    <th>Descripción</th>
                    <th>Stock</th>
                    <th>Acción</th>
                    <th>Acción</th>
                </tr>
            </thead>
            <tbody>
                <% 
                    for (Producte prod : l_prods) {
                        Item item = dao_item.get_item(prod.getcodi_producte());
                %>
                    <tr>
                        <td><img src="ImagenServlet?id=<%= item.getcodi_item() %>" /></td>
                        <td><a href="visualizar_producto.jsp?codi_producte=<%= item.getcodi_item()%>"><%= item.getnom_item() %></a></td>
                        <td><%= item.getdescripcio() %></td>
                        <td><%= item.getstock() %></td>
                        <td>
                            <form name="mod_producto" action="modificar_producto.jsp" method="post">
                                <input type="hidden" name="codi_producte" value="<%= prod.getcodi_producte() %>" />
                                <button type="submit" name="modificar_producto">Modificar</button>
                            </form>
                        </td>
                        <td>
                            <form name="eli_producto" action="eliminar_producto.jsp" method="post">
                                <input type="hidden" name="codi_producte" value="<%= prod.getcodi_producte() %>" />
                                <button type="submit" name="eliminar_producto">Eliminar</button>
                            </form>
                        </td>
                    </tr>
                <% 
                    }
                %>
            </tbody>
        </table>

        <div class="button-container">
            <form name="crear_producto" action="crear_producto.jsp" method="post">
                <button name="crear_producto">Crear Producto</button>
            </form>
        </div>
            
    </body>
</html>