package com.example.solulab2.entity;

public class Bloque {

    private String estado = "noDescubierto";
    private Integer bombasAlrededor =  0;
    private boolean tieneBomba = false;

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public Integer getBombasAlrededor() {
        return bombasAlrededor;
    }

    public void setBombasAlrededor(Integer bombasAlrededor) {
        this.bombasAlrededor = bombasAlrededor;
    }

    public boolean isTieneBomba() {
        return tieneBomba;
    }

    public void setTieneBomba(boolean tieneBomba) {
        this.tieneBomba = tieneBomba;
    }
}
