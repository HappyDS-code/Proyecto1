/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package clases;
import P1_T4_DAO_Oracle.Abstract_Connexion_Oracle;
import P1_T4_DAO_Oracle.DAO_UnitatMesura_Oracle;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.PreparedStatement;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author Usuari
 */
public class Usuario extends Abstract_Connexion_Oracle{
    int id_usu;
    String nom;
    String contra;

    public Usuario() {
        super();
    }

    public Usuario(int id_usu, String nom, String contra) {
        this.id_usu = id_usu;
        this.nom = nom;
        this.contra = contra;
    }
    
    public Usuario getUsuario(String nom, String contra){
        Usuario usu = null;
        PreparedStatement st = null;
        ResultSet rs = null;       
        try{
            connect();
            Connection conn = getConnection();
            
            
            String query = "SELECT * FROM USUARIO WHERE nombre=? AND contra=?";
            st = conn.prepareStatement(query);
            st.setString(1, nom);
            st.setString(2, contra);
            rs = st.executeQuery();
            
            if(rs.next()){
                int id_usu1 = rs.getInt("ID_USU");
                String nom1 = rs.getString("NOMBRE");
                String contra1 = rs.getString("CONTRA");
                usu = new Usuario(id_usu1, nom1, contra1);
            }else{
                usu = null;
            }
        }catch(SQLException e){
            System.out.println("Error al ejecutar la consulta" + e.getMessage());
        } catch (ClassNotFoundException ex) {
            Logger.getLogger(DAO_UnitatMesura_Oracle.class.getName()).log(Level.SEVERE, null, ex);
        }finally{
            try {
                if (rs != null) {
                    rs.close();
                }
                if (st != null) {
                    st.close();
                }
                disconnect();
            } catch (SQLException e) {
                System.out.println("Error al cerrar los recursos: " + e.getMessage());
            } catch (ClassNotFoundException ex) {
                Logger.getLogger(DAO_UnitatMesura_Oracle.class.getName()).log(Level.SEVERE, null, ex);
            }
        }
        
        return usu;
    }
}
