<%-- 
    Document   : crear_componente
    Created on : 13 dic 2025, 11:42:32
    Author     : Adrian
--%>


<%@page import="java.io.ByteArrayOutputStream"%>
<%@page import="java.io.InputStream"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="P1_T4_DAO_Oracle.*"  %>
<%@page import="P1_T4_Model.*" %>
<%@page import="javax.servlet.http.Part"%>

<% 
    

DAO_UnitatMesura_Oracle dao_unitat = new DAO_UnitatMesura_Oracle();
List<Unitat_mesura> l_unitat = dao_unitat.get_unitats_mesura();
DAO_Proveidor_Oracle dao_proveidors = new DAO_Proveidor_Oracle();
List<Proveidor> l_proveidors = dao_proveidors.get_proveidors();

if(request.getParameter("nombre") != null ){
    
    String nombre = request.getParameter("nombre");
    String descripcion = request.getParameter("descripcion");
    int stock = Integer.parseInt(request.getParameter("stock"));
    int id_fabricante = Integer.parseInt(request.getParameter("id_fabricante"));
    int id_mesura = Integer.parseInt(request.getParameter("unidad_medida"));
    
    //Foto
    //Part filePart = request.getPart("foto_componente");

    byte[] fotoBytes = null;

    /* if(filePart != null && filePart.getSize() > 0){

        InputStream is = filePart.getInputStream();

        ByteArrayOutputStream buffer =
            new ByteArrayOutputStream();

        byte[] data = new byte[1024];
        int bytesRead;

        while((bytesRead = is.read(data)) != -1){
            buffer.write(data, 0, bytesRead);
        }

        fotoBytes = buffer.toByteArray();
    }  */
    //Fin Foto
    
    if(stock >= 1 && id_mesura != -1){
        DAO_Item_Oracle dao_item = new DAO_Item_Oracle();
        boolean anadido_item = dao_item.afegir_item(new Item(descripcion,'N',fotoBytes,nombre,stock));
        if(anadido_item){
            DAO_Component_Oracle dao_component = new DAO_Component_Oracle();
            Item item = dao_item.get_item_by_nombre(nombre);
            boolean anadido_component = dao_component.anadir_componente(new Component(item.getcodi_item(),id_fabricante,id_mesura));
            out.println("<h1>ENTRA AL ANADIDO ITEM</h1>" + anadido_component);
            if(anadido_component){
                // Obtener los proveedores seleccionados y sus precios (aquí asumo que los recibes de alguna forma)
                String[] proveedoresSeleccionados = request.getParameterValues("proveedores[]");  // Proveedores seleccionados
                for (String idProveedor : proveedoresSeleccionados) {
                    System.out.println("ENTRA EN PROVEDORES");
                    // Obtener el precio para cada proveedor
                    String precioParam = request.getParameter("precio_prov" + idProveedor);  // Asumimos que el nombre del campo es "precio_prov{idProveedor}"
                    int precio = Integer.parseInt(precioParam);  // Convertir a número

                    // Insertar en la tabla COMPRES
                    DAO_Compres_Oracle dao_compres = new DAO_Compres_Oracle();
                    boolean anadido_compra = dao_compres.insertarCompra(new Compres(item.getcodi_item(), Integer.parseInt(idProveedor), precio));

                    if (!anadido_compra) {
                        // Manejar error si no se puede insertar
                        System.out.println("Error al añadir el proveedor " + idProveedor + " para el componente.");
                        break;  // Salir del loop si ocurre un error
                    }
                }

                response.sendRedirect("componentes.jsp");
                return;
            }
        }
    }
    
}
    
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Crear Componente</title>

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
            max-width: 900px;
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

        .btn {
            padding: 10px 18px;
            border-radius: 5px;
            border: none;
            cursor: pointer;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
        }

        .btn-primario {
            background-color: #1e88e5;
            color: white;
        }

        .btn-secundario {
            background-color: #43a047;
            color: white;
        }

        .btn-volver {
            color: #1e3a5f;
            text-decoration: underline;
        }

        .btn:hover {
            opacity: 0.9;
        }
    </style>
</head>

<body>

<header>
    <a href="productos.jsp"><img src="img/logo.png" /></a>
    <h2>Gestión de Componentes</h2>
</header>

<div class="container">
    
    <h1>Crear Componente</h1>
    
    <form name="crear_componente" action="#" method="post">

        <label>Nombre</label>
        <input type="text" name="nombre" required>

        <label>Descripción</label>
        <input type="text" name="descripcion" required>

        <label>Stock</label>
        <input type="number" name="stock" min="0" required>

        <!--<label>Foto del componente</label>
        <input type="file" name="foto_componente">-->
        
        <label>Id del Fabricante</label>
        <input type="number" name="id_fabricante" required>
        
        <label>Unidad de medida</label>
        <select name="unidad_medida">
            <option value="-1">Seleccionar</option>
            <%
                for(Unitat_mesura uni : l_unitat) {
            %>
                <option value="<%= uni.getid() %>"><%= uni.getnom() %></option>
            <%
                }
            %>
        </select>

        <h3>Proveedores</h3>

        <table id="tabla_proveedores">
            <tr>
                <th>Proveedor</th>
                <th>Precio (€)</th>
                <th>Activo</th>
            </tr>
            <% for (Proveidor prov : l_proveidors){%> 
                <tr>
                    <td><%= prov.getRao_social() %></td>
                    <td>
                        <input type="number" name="precio_prov<%= prov.getCodi_proveidor() %>" min="0">
                    </td>
                    <td><input type="checkbox" name="proveedores[]" value="<%= prov.getCodi_proveidor() %>" ></td>
                </tr>
            <% } %>
        </table>

        <div class="acciones">
            <input type="submit" name="anadir_componente" value="Crear Componente">
            <a href="componentes.jsp" class="btn-volver">Volver</a>
        </div>

    </form>
</div>

</body>
</html>