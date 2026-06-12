<%-- 
    Document   : index
    Created on : 27 de nov. 2025, 16:36:05
    Author     : Usuari
--%>

<%@page import="java.lang.System.Logger"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="clases.Usuario" %>


<%
    String error = "";
    if (request.getParameter("usu") != null && request.getParameter("contra") != null) {
        String user = request.getParameter("usu");
        String pass = request.getParameter("contra");
        
        Usuario usu = new Usuario();
        
        try{
            usu = usu.getUsuario(user,pass);
            if(usu != null){
                session.setAttribute("usuario", usu);
                response.sendRedirect("productos.jsp");
            }else{
                error = "Usuario no encontrado";
            }
        }catch(Exception e){
            error = e.getMessage();
        }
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
            h2 {
                color: #BDD5DB;
                text-align: center;
                font-size: 2rem;
            }
            .container {
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }
            form {
                background-color: #FFFFFF;
                padding: 2rem;
                border-radius: 8px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
                width: 100%;
                max-width: 400px;
            }
            label {
                display: block;
                margin-bottom: 8px;
                color: #00679B;
                font-size: 1.1rem;
            }
            input[type="text"], input[type="password"] {
                width: 100%;
                padding: 10px;
                margin-bottom: 16px;
                border: 1px solid #0094DF;
                border-radius: 4px;
                font-size: 1rem;
                color: #012030;
            }
            input[type="submit"] {
                width: 100%;
                padding: 10px;
                background-color: #00679B;
                border: none;
                color: white;
                font-size: 1.1rem;
                border-radius: 4px;
                cursor: pointer;
            }
            input[type="submit"]:hover {
                background-color: #BDD5DB;
            }
            img {
                display: block;
                margin: 0 auto 20px;
                width: 100px;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <form name="f" action="#" method="post">
                <img src="img/logo.png" alt="Logo">
                <h2>Login</h2>
                <label for="usu">Usuario:</label>
                <input type="text" name="usu" id="usu" />
                <label for="contra">Contraseña:</label>
                <input type="password" name="contra" id="contra">
                <input type="submit" name="enviar" value="Iniciar sesión" />            
            </form>
            <p> <%= error %> </p>
        </div>
    </body>
</html>

