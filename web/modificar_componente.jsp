<%@page import="P1_T4_DAO_Oracle.*"%>
<%@page import="P1_T4_Model.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="P1_T4_Model.Compres"%>
<%@page import="P1_T4_Model.Proveidor"%>

<%
    DAO_Component_Oracle dao_component = new DAO_Component_Oracle();
    DAO_Item_Oracle dao_item = new DAO_Item_Oracle();
    DAO_UnitatMesura_Oracle dao_unitat = new DAO_UnitatMesura_Oracle();
    DAO_Compres_Oracle dao_compres = new DAO_Compres_Oracle();
    DAO_Proveidor_Oracle dao_proveidor = new DAO_Proveidor_Oracle();

    int codi_component = Integer.parseInt(request.getParameter("codi_component"));

    List<Compres> compras = dao_compres.getCompresComponente(codi_component);
    List<Proveidor> proveedores = dao_proveidor.get_proveidors();
    
    Component component = dao_component.get_component(codi_component);
    Item item = dao_item.get_item(codi_component);

    if(request.getParameter("guardar") != null){

        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        int stock = Integer.parseInt(request.getParameter("stock"));
        int id_fabricante = Integer.parseInt(request.getParameter("id_fabricante"));
        int id_mesura = Integer.parseInt(request.getParameter("id_mesura"));

        Item item_mod = new Item(
                codi_component,
                descripcion,
                'N',
                item.getfoto(),
                nombre,
                stock
        );

        Component component_mod = new Component(
                codi_component,
                id_fabricante,
                id_mesura
        );

        dao_item.modificar_item(item_mod);
        dao_component.modificar_component(component_mod);

        for(Compres compra : compras){

            String precio =
                request.getParameter(
                    "precio_" + compra.getcodi_proveidor()
                );

            if(precio != null){
                compra.setPreu(Integer.parseInt(precio));
                dao_compres.modificar_compra(compra);
            }
        }
        
        for(Compres compra : compras){

            if(request.getParameter(
                    "eliminar_" +
                    compra.getcodi_proveidor()) != null){

                dao_compres.eliminar_compra(
                    codi_component,
                    compra.getcodi_proveidor()
                );
            }
        }
        
        for(Proveidor prov : proveedores){

            if(request.getParameter(
                    "add_" +
                    prov.getCodi_proveidor()) != null){

                String precio =
                    request.getParameter(
                        "nuevoPrecio_" +
                        prov.getCodi_proveidor()
                    );

                if(precio != null &&
                   !precio.isEmpty()){

                    dao_compres.insertarCompra(
                        new Compres(
                            codi_component,
                            prov.getCodi_proveidor(),
                            Integer.parseInt(precio)
                        )
                    );
                }
            }
        }
        
        response.sendRedirect("componentes.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Modificar Componente</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #F4F8FB;
            margin: 0;
            padding: 0;
            color: #012030;
        }
        
        img{
            display: block;
            margin: 0 auto;
        }
        
        h1 {
            color: #BDD5DB;
            text-align: center;
            font-size: 2.5rem;
        }

        .container {
            width: 700px;
            margin: 30px auto;
            background-color: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        label {
            display: block;
            margin-top: 15px;
            margin-bottom: 5px;
            color: #00679B;
            font-weight: bold;
        }

        input[type="text"],
        input[type="number"],
        select {
            width: 100%;
            padding: 10px;
            border: 1px solid #0094DF;
            border-radius: 4px;
            box-sizing: border-box;
        }

        .acciones {
            margin-top: 30px;
            display: flex;
            justify-content: center;
            gap: 15px;
        }

        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            font-size: 1rem;
        }

        .guardar {
            background-color: #00679B;
            color: white;
        }

        .guardar:hover {
            background-color: #0094DF;
        }

        .volver {
            background-color: #BDD5DB;
            color: #012030;
        }

        .volver:hover {
            background-color: #a9c5cb;
        }
    </style>

</head>

<body>
    
    <a href="productos.jsp"><img src="img/logo.png" width="100" /></a>
    <h1>Modificar Componente</h1>

    <div class="container">

        <form method="post">

            <input type="hidden"
                   name="codi_component"
                   value="<%= codi_component %>">

            <label>Nombre</label>
            <input type="text"
                   name="nombre"
                   value="<%= item.getnom_item() %>"
                   required>

            <label>Descripción</label>
            <input type="text"
                   name="descripcion"
                   value="<%= item.getdescripcio() %>"
                   required>

            <label>Stock</label>
            <input type="number"
                   name="stock"
                   value="<%= item.getstock() %>"
                   required>

            <label>ID Fabricante</label>
            <input type="number"
                   name="id_fabricante"
                   value="<%= component.getcodi_fabricant() %>"
                   required>

            <label>Unidad de medida</label>

            <select name="id_mesura">

                <%
                    for(Unitat_mesura uni : dao_unitat.get_unitats_mesura()){
                %>

                <option value="<%= uni.getid() %>"
                    <%= component.getid_unitat_mesura() == uni.getid() ? "selected" : "" %>>
                    <%= uni.getnom() %>
                </option>

                <%
                    }
                %>

            </select>
                
            <h3>Proveedores actuales</h3>

            <table>
                <tr>
                    <th>Proveedor</th>
                    <th>Precio (€)</th>
                    <th>Eliminar</th>
                </tr>

                <% for(Compres compra : compras){ %>

                <tr>

                    <td>
                        <%
                            String nombreProveedor = "";

                            for(Proveidor p : proveedores){
                                if(p.getCodi_proveidor() ==
                                        compra.getcodi_proveidor()){
                                    nombreProveedor = p.getRao_social();
                                    break;
                                }
                            }
                        %>

                        <%= nombreProveedor %>
                    </td>

                    <td>
                        <input type="number"
                               step="0.01"
                               name="precio_<%= compra.getcodi_proveidor() %>"
                               value="<%= compra.getpreu() %>">
                    </td>

                    <td>
                        <input type="checkbox"
                               name="eliminar_<%= compra.getcodi_proveidor() %>">
                    </td>

                </tr>

                <% } %>

            </table>

            <h3>Añadir proveedores</h3>

            <table>
                <tr>
                    <th>Proveedor</th>
                    <th>Precio (€)</th>
                    <th>Añadir</th>
                </tr>

                <%
                    for(Proveidor prov : proveedores){

                        boolean existe = false;

                        for(Compres compra : compras){
                            if(compra.getcodi_proveidor()
                                    == prov.getCodi_proveidor()){
                                existe = true;
                                break;
                            }
                        }

                        if(!existe){
                %>

                <tr>

                    <td><%= prov.getRao_social() %></td>

                    <td>
                        <input type="number"
                               step="1"
                               name="nuevoPrecio_<%= prov.getCodi_proveidor() %>">
                    </td>

                    <td>
                        <input type="checkbox"
                               name="add_<%= prov.getCodi_proveidor() %>">
                    </td>

                </tr>

                <%
                        }
                    }
                %>

            </table>
                
            <div class="acciones">

                <input type="submit"
                       name="guardar"
                       value="Guardar Cambios"
                       class="btn guardar">

                <a href="componentes.jsp"
                   class="btn volver">
                    Cancelar
                </a>

            </div>

        </form>

    </div>

</body>
</html>