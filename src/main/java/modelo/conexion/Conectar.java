/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */


package modelo.conexion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class Conectar {

    private static String ruta = System.getenv("DB_URL");
    private static String user = System.getenv("DB_USER");
    private static String pass = System.getenv("DB_PASSWORD");

    static {
        if (ruta == null) {
            ruta = "jdbc:mysql://localhost:3306/gestionaerolinea";
        }
        if (user == null) {
            user = "root";
        }
        if (pass == null) {
            pass = "2727";
        }
    }

    public static Connection conexion;
    public static Statement consulta;

    public static Connection conexi() {
        try {
            conexion = DriverManager.getConnection(ruta, user, pass);
            consulta = conexion.createStatement();
        } catch (SQLException e) {
            conexion = null;
            consulta = null;
            e.printStackTrace();
        }
        return conexion;
    }

    public static Statement consultas() {
        return consulta;
    }
}
