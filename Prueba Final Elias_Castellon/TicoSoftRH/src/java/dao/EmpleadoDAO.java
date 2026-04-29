package dao;

import db.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import modelo.Empleado;

public class EmpleadoDAO {

    public ArrayList<Empleado> listar() throws Exception {

        ArrayList<Empleado> lista = new ArrayList<>();

        String sql = "SELECT id_empleado, nombre, apellido FROM Empleados WHERE estado = 'ACTIVO'";

        Connection con = Conexion.conectar();
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Empleado emp = new Empleado(
                    rs.getInt("id_empleado"),
                    rs.getString("nombre"),
                    rs.getString("apellido")
            );

            lista.add(emp);
        }

        rs.close();
        ps.close();
        con.close();

        return lista;
    }
}