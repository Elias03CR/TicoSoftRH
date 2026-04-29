package dao;

import db.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import modelo.Salario;

public class SalarioDAO {

    public ArrayList<Salario> buscarSalarios(int id, int anio) throws Exception {

        ArrayList<Salario> lista = new ArrayList<>();

        String sql = "SELECT anio, mes, salario_bruto "
                + "FROM Salarios "
                + "WHERE id_empleado = ? "
                + "AND ((anio = ? AND mes = 12) OR (anio = ? AND mes BETWEEN 1 AND 11)) "
                + "ORDER BY anio, mes";

        Connection con = Conexion.conectar();
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);
        ps.setInt(2, anio - 1);
        ps.setInt(3, anio);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Salario sal = new Salario(
                    rs.getInt("anio"),
                    rs.getInt("mes"),
                    rs.getDouble("salario_bruto")
            );

            lista.add(sal);
        }

        rs.close();
        ps.close();
        con.close();

        return lista;
    }
}