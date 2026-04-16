package com.example.solulab1prueba.entity;

import jakarta.persistence.Column;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "cadenas_hoteleras")
public class CadenasHoteleras {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idcadena", nullable=false)
    private Integer idcadena;

    @Column(name = "nombre",  length = 60)
    private String nombre;

    @Column(name = "pais_origen",  length = 50)
    private String pais_origen;

    @Column(name = "anio_fundacion")
    private Integer anio_fundacion;

    @Column(name = "sitio_web",  length = 10)
    private String sitio_web;
}
