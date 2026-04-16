package com.example.solulab.controller;

import com.example.solulab.entity.Distributors;
import com.example.solulab.repository.DistributorsRepository;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping(name = "/distribuidoras")
public class DistributorsController {

    //para utilizar el repositorio
    final DistributorsRepository distributorsRepository;

    public DistributorsController(DistributorsRepository distributorsRepository) {this.distributorsRepository = distributorsRepository;}

    @GetMapping("/distribuidoras/lista")
    public String listarDistribuidoras(Model model){
        List<Distributors> distributors = distributorsRepository.findAll(Sort.by("nombre"));
        model.addAttribute("listaDistribuidoras",distributors);
        return "distribuidoras/lista";
    }

    @GetMapping("/distribuidoras/nuevo")
    public String nuevoDistribuidora(Model model){
        return "distribuidoras/nuevo";
    }

    @PostMapping("/distribuidoras/guardar")
    public String guardarDistribuidora(Distributors distribuidora){
        distributorsRepository.save(distribuidora);
        return "redirect:/distribuidoras/lista";
    }

    @GetMapping("/distribuidoras/editar")
    public String editarDistribuidoras(Model model, @RequestParam("id") int iddistribuidora){

        Optional<Distributors> optDistributors = distributorsRepository.findById(iddistribuidora);

        if(optDistributors.isPresent()){
            Distributors distributor = optDistributors.get();
            model.addAttribute("distribuidora",distributor);
            return "distribuidoras/editar";
        }else {
            return "redirect:/distribuidoras/lista";
        }
    }



}
