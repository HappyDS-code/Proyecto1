<%@page import="P1_T4_DAO_Oracle.*"%>
<%@page import="P1_T4_Model.*"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
DAO_Producte_Oracle dao_producto = new DAO_Producte_Oracle();
DAO_Item_Oracle dao_item = new DAO_Item_Oracle();
DAO_FormacioProducte dao_formacio = new DAO_FormacioProducte();
DAO_Component_Oracle dao_component = new DAO_Component_Oracle();

int codi_producte =
    Integer.parseInt(
        request.getParameter("codi_producte")
    );

Producte producto =
    dao_producto.get_producto(codi_producte);

Item item =
    dao_item.get_item(codi_producte);

List<Formacio_producte> formacions =
    dao_formacio.get_formacio_producte_by_producto(
        codi_producte
    );

List<Component> components =
    dao_component.get_components();

if(request.getParameter("guardar") != null){

    String nombre =
        request.getParameter("nombre");

    String descripcion =
        request.getParameter("descripcion");

    int stock =
        Integer.parseInt(
            request.getParameter("stock")
        );

    Item item_mod =
        new Item(
            codi_producte,
            descripcion,
            'S',
            item.getfoto(),
            nombre,
            stock
        );

    dao_item.modificar_item(item_mod);

    for(Formacio_producte fp : formacions){

        String cantidad =
            request.getParameter(
                "cantidad_" +
                fp.getCodi_item()
            );

        if(cantidad != null){

            fp.setQuantitat(
                Integer.parseInt(cantidad)
            );

            dao_formacio.modificar_quantitat(fp);
        }
    }

    for(Formacio_producte fp : formacions){

        if(request.getParameter(
            "eliminar_" +
            fp.getCodi_item()
        ) != null){

            dao_formacio.eliminar_formacio(
                codi_producte,
                fp.getCodi_item()
            );
        }
    }

    for(Component comp : components){

        if(request.getParameter(
            "add_" +
            comp.getcodi_component()
        ) != null){

            String cantidad =
                request.getParameter(
                    "nuevaCantidad_" +
                    comp.getcodi_component()
                );

            if(cantidad != null &&
               !cantidad.isEmpty()){

                dao_formacio.insertar_formacio(
                    new Formacio_producte(
                        comp.getcodi_component(),
                        codi_producte,
                        Integer.parseInt(cantidad)
                    )
                );
            }
        }
    }

    response.sendRedirect("productos.jsp");
    return;
}

%>

<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<title>Modificar Producto</title>

<style>

    body{
        font-family: Arial, sans-serif;
        background-color: #F4F8FB;
        margin: 0;
        padding: 0;
        color: #012030;
    }

    h1{
        color:#BDD5DB;
        text-align:center;
        font-size:2.5rem;
    }

    h3{
        color:#00679B;
    }

    img{
        display: block;
        margin: 0 auto;
    }

    .container{
        width:800px;
        margin:30px auto;
        background:white;
        padding:25px;
        border-radius:8px;
        box-shadow:0 4px 8px rgba(0,0,0,0.1);
    }

    label{
        display:block;
        margin-top:15px;
        margin-bottom:5px;
        color:#00679B;
        font-weight:bold;
    }

    input[type=text],
    input[type=number]{
        width:100%;
        padding:10px;
        border:1px solid #0094DF;
        border-radius:4px;
        box-sizing:border-box;
    }

    table{
        width:100%;
        border-collapse:collapse;
        margin-top:15px;
    }

    th,td{
        border:1px solid #DDD;
        padding:10px;
    }

    th{
        background:#BDD5DB;
    }

    .acciones{
        margin-top:20px;
        display:flex;
        justify-content:center;
        gap:15px;
    }

    .btn{
        padding:10px 20px;
        border:none;
        border-radius:4px;
        cursor:pointer;
        text-decoration:none;
    }

    .guardar{
        background:#00679B;
        color:white;
    }

    .volver{
        background:#BDD5DB;
        color:#012030;
    }

</style>

</head>

<body>

    <a href="productos.jsp"><img src="img/logo.png" width="100px" /></a>
    <h1>Modificar Producto</h1>

    <div class="container">

    <form method="post">

    <input type="hidden"
        name="codi_producte"
        value="<%= codi_producte %>">

    <label>Nombre</label> <input type="text"
        name="nombre"
        value="<%= item.getnom_item() %>"
        required>

    <label>Descripción</label> <input type="text"
        name="descripcion"
        value="<%= item.getdescripcio() %>"
        required>

    <label>Stock</label> <input type="number"
        name="stock"
        value="<%= item.getstock() %>"
        required>

    <h3>Componentes actuales</h3>

    <table>

    <tr>
        <th>Componente</th>
        <th>Cantidad</th>
        <th>Eliminar</th>
    </tr>

    <%
    for(Formacio_producte fp : formacions){

    Item itemComp =
        dao_item.get_item(
            fp.getCodi_item()
        );

    %>

    <tr>

    <td>
        <%= itemComp.getnom_item() %>
    </td>

    <td>
        <input type="number"
               name="cantidad_<%= fp.getCodi_item() %>"
               value="<%= fp.getQuantitat() %>">
    </td>

    <td>
        <input type="checkbox"
               name="eliminar_<%= fp.getCodi_item() %>">
    </td>

    </tr>

    <%
    }
    %>

    </table>


    <h3>Añadir componentes</h3>

    <table>

        <tr>
            <th>Componente</th>
            <th>Cantidad</th>
            <th>Añadir</th>
        </tr>

        <%
        for(Component comp : components){

        boolean existe = false;

        for(Formacio_producte fp : formacions){

            if(fp.getCodi_item() ==
               comp.getcodi_component()){

                existe = true;
                break;
            }
        }

        if(!existe){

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
                <input type="number"
                       name="nuevaCantidad_<%= comp.getcodi_component() %>"
                       value="1">
            </td>

            <td>
                <input type="checkbox"
                       name="add_<%= comp.getcodi_component() %>">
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

            <a href="productos.jsp"
            class="btn volver">
            Cancelar </a>

        </div>

    </form>

    </div>

</body>
</html>
