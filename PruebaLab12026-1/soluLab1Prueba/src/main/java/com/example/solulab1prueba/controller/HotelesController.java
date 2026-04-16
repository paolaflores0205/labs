package com.example.solulab1prueba.controller;

import com.example.solulab1prueba.entity.CadenasHoteleras;
import com.example.solulab1prueba.entity.Hoteles;
import com.example.solulab1prueba.repository.CadenasHotelerasRepository;
import com.example.solulab1prueba.repository.HotelesRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/hoteles")
public class HotelesController {
    private final HotelesRepository hotelesRepository;
    private final CadenasHotelerasRepository cadenasHotelerasRepository;
//    public HotelesController(HotelesRepository hotelesRepository) {
//        this.hotelesRepository = hotelesRepository;
//
//    }


    public HotelesController(HotelesRepository hotelesRepository, CadenasHotelerasRepository cadenasHotelerasRepository) {
        this.hotelesRepository = hotelesRepository;
        this.cadenasHotelerasRepository = cadenasHotelerasRepository;
    }

    @GetMapping("/lista")
    public String listaHoteles(Model model){
        List<Hoteles> listaHoteles = hotelesRepository.listaHotelesPorCalifDesc();
        model.addAttribute("listaHoteles",listaHoteles);
        return "hoteles/lista";
    }

    @GetMapping("/editar/{id}")
    public String editarHotel(@PathVariable("id") int id, Model model){
        Optional<Hoteles> hotel = hotelesRepository.findById(id);

        if(hotel.isPresent()){
            Hoteles obj = hotel.get();
            model.addAttribute("hotel", obj);
            model.addAttribute("listaCadenas",cadenasHotelerasRepository.findAll())
            return "hoteles/editar";
        } else {
            return "redirect:/hoteles/lista";
        }
    }

    @PostMapping("/guardar")
    public String guardarHotel(@RequestParam("id") String idHotel, Model model){
        employeesRepository.actualizarEmployee(depId,jobId,employeeId);
        return "redirect:/empleados/lista";
        /*
        Luego de guardar, redireccionamos a la lista de transportistas
        con redirect
        */
    }



}
