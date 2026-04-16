package com.example.solulab1prueba.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "hoteles")
public class Hoteles {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idhotel", nullable=false)
    private Integer idhotel;

    @Column(name = "nombre",  length = 60)
    private String nombre;

    @Column(name = "direccion",  length = 200)
    private String direccion;

    @Column(name = "ciudad",  length = 50)
    private String ciudad;

    @Column(name = "pais",  length = 50)
    private String pais;

    @Column(name = "telefono",  length = 20)
    private String telefono;

    @Column(name = "email",  length = 100)
    private String email;


    @Column(name = "calificacion", precision = 3, scale = 2)
    private Double calificacion;

    @Column(name = "estrellas")
    private Integer estrellas;

    @ManyToOne
    @JoinColumn(name="id_cadena")
    private CadenasHoteleras cadenasHoteleras;
}
