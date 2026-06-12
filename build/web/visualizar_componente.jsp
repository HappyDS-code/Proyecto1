<%@page import="java.util.List"%>
<%@page import="P1_T4_DAO_Oracle.*"%>
<%@page import="P1_T4_Model.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    int codi_component = Integer.parseInt(request.getParameter("codi_component"));

    DAO_Component_Oracle dao_component = new DAO_Component_Oracle();
    DAO_Item_Oracle dao_item = new DAO_Item_Oracle();
    DAO_Compres_Oracle dao_compres = new DAO_Compres_Oracle();
    DAO_Proveidor_Oracle dao_proveidor = new DAO_Proveidor_Oracle();
    DAO_UnitatMesura_Oracle dao_unitat = new DAO_UnitatMesura_Oracle();

    Component component = dao_component.get_component(codi_component);
    Item item = dao_item.get_item(codi_component);

    List<Compres> compras =
            dao_compres.getCompresComponente(codi_component);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Visualizar Componente</title>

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

        .container {
            width: 800px;
            margin: 30px auto;
            background-color: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .campo {
            margin-bottom: 15px;
        }

        .titulo {
            font-weight: bold;
            color: #00679B;
            margin-bottom: 5px;
        }

        .valor {
            padding: 10px;
            background-color: #F9FAFB;
            border: 1px solid #DDD;
            border-radius: 4px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        table th,
        table td {
            border: 1px solid #DDD;
            padding: 12px;
        }

        table th {
            background-color: #BDD5DB;
            color: #012030;
        }

        table tr:nth-child(even) {
            background-color: #F9FAFB;
        }

        .acciones {
            text-align: center;
            margin-top: 30px;
        }

        .btn {
            background-color: #00679B;
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 4px;
        }

        .btn:hover {
            background-color: #0094DF;
        }
    </style>
</head>

<body>

    <h1>Visualizar Componente</h1>
    <div style="text-align:center;">
        <img
            width="150px"
            src="ImagenServlet?id=<%= item.getcodi_item() %>" />
    </div>
    
    <div class="container">

        <div class="campo">
            <div class="titulo">Código</div>
            <div class="valor">
                <%= component.getcodi_component() %>
            </div>
        </div>

        <div class="campo">
            <div class="titulo">Nombre</div>
            <div class="valor">
                <%= item.getnom_item() %>
            </div>
        </div>

        <div class="campo">
            <div class="titulo">Descripción</div>
            <div class="valor">
                <%= item.getdescripcio() %>
            </div>
        </div>

        <div class="campo">
            <div class="titulo">Stock</div>
            <div class="valor">
                <%= item.getstock() %>
            </div>
        </div>

        <div class="campo">
            <div class="titulo">Código Fabricante</div>
            <div class="valor">
                <%= component.getcodi_fabricant() %>
            </div>
        </div>

        <div class="campo">
            <div class="titulo">Unidad de Medida</div>
            <%
                String nombreUnidad = "";

                for(Unitat_mesura u : dao_unitat.get_unitats_mesura()){
                    if(u.getid() == component.getid_unitat_mesura()){
                        nombreUnidad = u.getnom();
                        break;
                    }
                }
            %>
            <div class="valor">
                <%= nombreUnidad %>
            </div>
        </div>

        <h3>Proveedores</h3>

        <table>

            <tr>
                <th>Código proveedor</th>
                <th>Precio (€)</th>
            </tr>

            <% for(Compres compra : compras){ %>

            <tr>

                <td>
                    <%
                        String nombreProveedor = "";

                        for(Proveidor p : dao_proveidor.get_proveidors()){
                            if(p.getCodi_proveidor() == compra.getcodi_proveidor()){
                                nombreProveedor = p.getRao_social();
                                break;
                            }
                        }
                    %>

                    <%= nombreProveedor %>
                </td>

                <td>
                    <%= compra.getpreu() %>
                </td>

            </tr>

            <% } %>

        </table>

        <div class="acciones">
            <a href="componentes.jsp" class="btn">
                Volver
            </a>
        </div>

    </div>

</body>
</html>