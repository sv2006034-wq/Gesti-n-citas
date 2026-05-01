
package com.hospital.modelo;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
    
    Connection conectar;
    
    public Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("cargo todo");
            conectar = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/citas_medicas?useSSL=false&serverTimezone=UTC",
                "root",
                ""
            );
            
            System.out.println("Carga exitosa");
        } catch (ClassNotFoundException e){
            System.err.println("error al cargar");
            e.printStackTrace();
        } catch (SQLException e){
            System.err.println("ERROR de SQL al conectar:");
            System.err.println("   Mensaje: " + e.getMessage());
            System.err.println("   Código: " + e.getErrorCode());
            e.printStackTrace();   
                }
            
        return conectar;
    }
}
    