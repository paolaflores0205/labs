package com.example.solulab.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Entity
@Getter
@Setter
public class Platforms {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idplataforma", nullable = false)
    private Integer idplataforma;

    @Column(name = "nombre", length = 50)
    private String nombre;

    @Column(name = "descripcion",length = 200)
    private String descripcion;


}
