package com.example.solulab.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "juegos")
public class Games {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idjuego", nullable = false)
    private Integer idjuego;

    @Column(name = "nombre", length = 50)
    private String nombre;

    @Column(name = "descripcion", length = 200)
    private String descripcion;

    @Column(name = "precio")
    private Double precio;

    @Column(name = "idgenero")
    private   Integer idgenero;

    @Column(name = "idplataforma")
    private   Integer idplataforma;

    @Column(name = "ideditora")
    private   Integer ideditora;

    @Column(name = "iddistribuidora")
    private   Integer iddistribuidora;



}
