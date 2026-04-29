package modelo;

public class Salario {

    private int anio;
    private int mes;
    private double monto;

    public Salario() {
    }

    public Salario(int anio, int mes, double monto) {
        this.anio = anio;
        this.mes = mes;
        this.monto = monto;
    }

    public int getAnio() {
        return anio;
    }

    public int getMes() {
        return mes;
    }

    public double getMonto() {
        return monto;
    }
}