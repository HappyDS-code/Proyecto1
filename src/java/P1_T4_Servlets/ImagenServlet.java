/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package P1_T4_Servlets;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import P1_T4_DAO_Oracle.DAO_Item_Oracle;
import P1_T4_Model.Item;

/**
 *
 * @author HappyDS
 */
@WebServlet(name = "ImagenServlet", urlPatterns = {"/ImagenServlet"})
public class ImagenServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(
                    request.getParameter("id")
            );

            DAO_Item_Oracle dao =
                    new DAO_Item_Oracle();

            Item item =
                    dao.get_item(id);

            if (item != null && item.getfoto() != null) {

                response.setContentType("image/jpeg");

                response.getOutputStream()
                        .write(item.getfoto());

            }

        } catch (Exception e) {

            e.printStackTrace();

        }
    }
}