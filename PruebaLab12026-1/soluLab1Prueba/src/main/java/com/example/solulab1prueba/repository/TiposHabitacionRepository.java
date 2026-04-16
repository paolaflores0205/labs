package com.example.solulab1prueba.repository;

import com.example.solulab1prueba.entity.Hoteles;
import com.example.solulab1prueba.entity.TiposHabitacion;
import org.springframework.data.jpa.repository.JpaRepository;

public interface TiposHabitacionRepository extends JpaRepository<TiposHabitacion, Integer> {
}
