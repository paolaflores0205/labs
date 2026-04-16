package com.example.solulab1prueba.controller;

import com.example.solulab1prueba.entity.CadenasHoteleras;
import com.example.solulab1prueba.repository.CadenasHotelerasRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;
@Controller
@RequestMapping("/cadenas")
public class CadenasHotelerasController {
    final CadenasHotelerasRepository cadenasHotelerasRepository;

    public CadenasHotelerasController(CadenasHotelerasRepository cadenasHotelerasRepository) {
        this.cadenasHotelerasRepository = cadenasHotelerasRepository;
    }

    @GetMapping("/lista")
    public String listarClinicas(Model model){
        List<CadenasHoteleras> listaCadenas = cadenasHotelerasRepository.findAll();
        model.addAttribute("listaCadenas",listaCadenas);
        return "cadenas/lista";
    }
    @GetMapping("/nuevo")
    public String nuevaCadena(){
        return  "cadenas/nuevo";
    }

    @PostMapping("/guardar")
    public String guardarCadena(CadenasHoteleras cadenasHoteleras){
        cadenasHotelerasRepository.save(cadenasHoteleras);
        return "redirect:/cadenas/lista";
        /*
        Luego de guardar, redireccionamos a la lista
        con redirect
        */
    }





}
