<%-- 
    Document   : componentes
    Created on : 9 de des. 2025, 20:08:22
    Author     : Usuari
--%>

<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="P1_T4_DAO_Oracle.*"  %>
<%@page import="P1_T4_Model.*" %>
<%@page import="java.util.Base64"%>

<%
    DAO_Component_Oracle dao_comp = new DAO_Component_Oracle();
    DAO_Item_Oracle dao_item = new DAO_Item_Oracle();
    String filtro = request.getParameter("filtro");

    List<Component> l_comps;

    if(filtro != null && !filtro.trim().isEmpty()){
        l_comps = dao_comp.buscar_componentes(filtro);
        filtro = null;
    }else{
        l_comps = dao_comp.get_components();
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
                text-align: center;
            }
            a {
                color: #0094DF;
                text-decoration: none;
                margin-right: 20px;
                padding: 10px;
                font-size: 1rem;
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
                <a href="productos.jsp">Productos</a>
                <a href="#">Componentes</a>
                <a href="index.jsp">Cerrar sesión</a>
            </div>
            <h1>Lista de Componentes</h1>
        </div>

        <div class="form-container">
            <form name="filtro_prod" action="#" method="get">
                <h3>Buscar Componente</h3>
                <input type="text" name="filtro" value="<%= request.getParameter("filtro") != null ? request.getParameter("filtro") : "" %>"/>
                <button name="filtro_producto">Filtrar</button>
                <a href="componentes.jsp"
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
                    <th>Id</th>
                    <th>Nombre</th>
                    <th>Descripción</th>
                    <th>Stock</th>
                    <th>Precio Medio</th>
                    <th>Acción</th>
                    <th>Acción</th>
                </tr>
            </thead>
            <tbody>
                <% 
                    for (Component comp : l_comps) {
                        Item it = dao_item.get_item(comp.getcodi_component());
                %>
                    <tr>
                        <td>
                            <img width="150" src="ImagenServlet?id=<%= it.getcodi_item() %>">
                        </td>
                        <td><%= it.getcodi_item() %></td>
                        <td><a href="visualizar_componente.jsp?codi_component=<%= comp.getcodi_component() %>"><%= it.getnom_item() %></a></td>
                        <td><%= it.getdescripcio() %></td>
                        <td><%= it.getstock() %></td>
                        <td><%= comp.getpreu_mig() %></td>
                        <td>
                            <form name="mod_producto" action="modificar_componente.jsp" method="post">
                                <input type="hidden" name="codi_component" value="<%= comp.getcodi_component() %>" />
                                <button type="submit" name="modificar_prodcuto">Modificar</button>
                            </form>
                        </td>
                        <td>
                            <form name="eli_producto" action="eliminar_componente.jsp" method="post">
                                <input type="hidden" name="codi_component" value="<%= comp.getcodi_component() %>" />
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
            <form name="crear_componente" action="crear_componente.jsp" method="post">
                <button name="crear_producto">Crear Componente</button>
            </form>
        </div>

    </body>
</html>