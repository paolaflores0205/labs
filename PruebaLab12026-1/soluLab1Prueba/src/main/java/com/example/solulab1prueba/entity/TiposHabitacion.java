package com.example.solulab1prueba.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
@Entity
@Table(name = "tipos_habitacion")
public class TiposHabitacion {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idtipo", nullable=false)
    private Integer idtipo;

    @Column(name = "nombre",  length = 50)
    private String nombre;

    @Column(name = "descripcion",  length = 200)
    private String descripcion;

    @Column(name = "capacidad")
    private Integer capacidad;


}
