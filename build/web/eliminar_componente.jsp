<%@page import="P1_T4_DAO_Oracle.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    int codi_component = Integer.parseInt(request.getParameter("codi_component"));

    if(request.getParameter("confirmar") != null){

        DAO_Compres_Oracle dao_compres = new DAO_Compres_Oracle();
        DAO_Component_Oracle dao_component = new DAO_Component_Oracle();
        DAO_Item_Oracle dao_item = new DAO_Item_Oracle();

        dao_compres.eliminar_compres(codi_component);

        boolean eliminado_component =
                dao_component.eliminar_component(codi_component);

        if(eliminado_component){
            dao_item.eliminar_item(codi_component);
        }

        response.sendRedirect("componentes.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Eliminar Componente</title>

        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #F4F8FB;
                margin: 0;
                padding: 0;
                color: #012030;

                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }

            .contenedor {
                background-color: #FFFFFF;
                padding: 2rem;
                border-radius: 8px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
                width: 450px;
                text-align: center;
            }

            h1 {
                color: #BDD5DB;
                font-size: 2rem;
                margin-bottom: 20px;
            }
            
            img{
                display: block;
                margin: 0 auto;
            }

            p {
                color: #012030;
                font-size: 1.1rem;
                margin-bottom: 30px;
            }

            .botones {
                display: flex;
                justify-content: center;
                gap: 15px;
            }

            .btn {
                padding: 10px 20px;
                border-radius: 4px;
                border: none;
                text-decoration: none;
                cursor: pointer;
                font-size: 1rem;
            }

            .eliminar {
                background-color: #00679B;
                color: white;
            }

            .eliminar:hover {
                background-color: #0094DF;
            }

            .cancelar {
                background-color: #BDD5DB;
                color: #012030;
            }

            .cancelar:hover {
                background-color: #9eb9c0;
            }
        </style>
    </head>

    <body>
        
        <div class="contenedor">
            <a href="productos.jsp"><img src="img/logo.png" width="100px" /></a>
            <h2>¿Deseas eliminar este componente?</h2>

            <p>Código componente: <strong><%= codi_component %></strong></p>

            <div class="botones">

                <form method="post">
                    <input type="hidden"
                           name="codi_component"
                           value="<%= codi_component %>">

                    <input type="submit"
                           name="confirmar"
                           value="Eliminar"
                           class="btn eliminar">
                </form>

                <a href="componentes.jsp" class="btn cancelar">
                    Cancelar
                </a>

            </div>

        </div>

    </body>
</html>
