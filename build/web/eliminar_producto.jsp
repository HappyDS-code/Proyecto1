<%@page import="P1_T4_DAO_Oracle.*"%>
<%@page import="P1_T4_Model.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String id = request.getParameter("codi_producte");

    if(id == null){
        response.sendRedirect("productos.jsp");
        return;
    }

    int codi_producte = Integer.parseInt(id);

    DAO_Item_Oracle dao_item_nombre = new DAO_Item_Oracle();
    Item item_producto = dao_item_nombre.get_item(codi_producte);
    
    if(request.getParameter("confirmar") != null){

        DAO_FormacioProducte dao_formacio =
            new DAO_FormacioProducte();

        DAO_Producte_Oracle dao_producto =
            new DAO_Producte_Oracle();

        DAO_Item_Oracle dao_item =
            new DAO_Item_Oracle();

        dao_formacio.eliminar_formacions_producto(
            codi_producte
        );

        dao_producto.eliminar_producto(
            codi_producte
        );

        dao_item.eliminar_item(
            codi_producte
        );

        response.sendRedirect("productos.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Eliminar Producto</title>

<style>

body {
    font-family: Arial, sans-serif;
    background-color: #F4F8FB;
    color: #012030;
    text-align: center;
    padding-top: 100px;
}

.contenedor{
    background:white;
    width:500px;
    margin:auto;
    padding:30px;
    border-radius:8px;
    box-shadow:0 4px 8px rgba(0,0,0,0.1);
}

h2{
    color:#00679B;
}

img{
    display: block;
    margin: 0 auto;
}

button{
    padding:10px 20px;
    margin:10px;
    border:none;
    border-radius:4px;
    cursor:pointer;
}

.eliminar{
    background:#C0392B;
    color:white;
}

.cancelar{
    background:#BDD5DB;
    color:#012030;
}

</style>

</head>

<body>

    <div class="contenedor">

        <a href="productos.jsp"><img src="img/logo.png" width="100px" /></a>
        <h2>Eliminar Producto</h2>

        <p style="font-size:18px;">
            ¿Seguro que deseas eliminar el producto?
        </p>

        <h3 style="
            color:#00679B;
            background:#F4F8FB;
            padding:15px;
            border-radius:8px;
            margin:20px 0;
        ">
            <%= item_producto.getnom_item() %>
        </h3>

        <form method="post">

            <input
                type="hidden"
                name="codi_producte"
                value="<%= codi_producte %>">

            <button
                class="eliminar"
                type="submit"
                name="confirmar">
                Eliminar Producto
            </button>

        </form>

        <a href="productos.jsp">
            <button class="cancelar">
                Cancelar
            </button>
        </a>

    </div>

</body>
</html>