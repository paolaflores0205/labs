package com.example.solulab1prueba.repository;

import com.example.solulab1prueba.entity.CadenasHoteleras;
import com.example.solulab1prueba.entity.Hoteles;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface HotelesRepository extends JpaRepository<Hoteles, Integer> {

    @Query(value="select * from hoteles h " +
            "order by h.calificacion desc",
            nativeQuery=true)
    List<Hoteles> listaHotelesPorCalifDesc();
}
