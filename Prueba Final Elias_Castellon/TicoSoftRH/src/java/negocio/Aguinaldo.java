package negocio;

import java.util.ArrayList;
import modelo.Salario;

public class Aguinaldo {

    public double calcular(ArrayList<Salario> lista) {

        if (lista == null || lista.isEmpty()) {
            return 0;
        }

        double suma = 0;

        for (Salario sal : lista) {
            suma += sal.getMonto();
        }

        return suma / lista.size();
    }
}