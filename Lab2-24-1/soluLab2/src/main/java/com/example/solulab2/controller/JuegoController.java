package com.example.solulab2.controller;

import com.example.solulab2.entity.Bloque;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping("/")
public class JuegoController {

    @GetMapping("/buscaminas")
    public String configuracionJuego(){
        return "newGame";
    }

    @GetMapping("/jugar")
    public  String jugar(HttpSession session, Model model, @RequestParam("filas") Integer filas,
                         @RequestParam("columnas") Integer columnas,
                         @RequestParam("intentos")  Integer intentos,
                         @RequestParam("bombas") Integer bombas,
                         @RequestParam("posiciones") String posiciones){
        //inicializo poniendo cada bloque en la matriz
        Bloque[][] matriz = new Bloque[filas][columnas];
        for (int i = 0; i < filas; i++) {
            for (int j = 0; j < columnas; j++) {
                matriz[i][j] = new Bloque();
            }
        }

        //proceso el string de posiciones
        String limpio = posiciones.replace("(","").replace(")","");
        String[] coordenadas = limpio.trim().split("\\s+" );


        //pongo las bombas
        for(String coord: coordenadas){
            if (coord.isEmpty()) continue;

            try{
                String[] partes = coord.split(",");
                int f = Integer.parseInt(partes[0].trim())-1;
                int c = Integer.parseInt(partes[1].trim())-1;

                if(f>=0 && f<filas && c>=0 && c<columnas){
                    matriz[f][c].setTieneBomba(true);
                }
            } catch (Exception e) {
                System.out.println("error: "+coord);
            }
        }

        //pongo los numeros en cada bloque
        for (int i = 0; i < filas; i++) {
            for (int j = 0; j < columnas; j++) {

                if(!matriz[i][j].isTieneBomba()){
                    //para los que no tienen bomba
                    int contador = 0;

                    //recorremos alrededor
                    for (int k = -1; k <= 1; k++) {
                        for (int l = -1; l <= 1; l++) {

                            int filaVec = i+k;
                            int colVec = j+l;

                            //validacion para no salir de la matriz
                            if(filaVec>=0 && filaVec<filas && colVec>=0 && colVec<columnas){
                                if(matriz[filaVec][colVec].isTieneBomba()){
                                    contador++;
                                }
                            }
                        }
                    }

                    //guardamos el numero
                    matriz[i][j].setBombasAlrededor(contador);
                }
            }
        }

        //para guardar en session
        session.setAttribute("matriz", matriz);
        session.setAttribute("intentosRestantes", intentos);
        session.setAttribute("filas", filas);
        session.setAttribute("columnas", columnas);

        //para enviar a la vista
        model.addAttribute("matriz", matriz);
        return "juego";

    }

    @PostMapping("/minar")
    public String minar(@RequestParam("coordenada") String coordenada, HttpSession session, Model model){
        //recuero datos de la sesion
        Bloque[][] matriz = (Bloque[][]) session.getAttribute("matriz");
        Integer filas = (Integer) session.getAttribute("filas");
        Integer columnas = (Integer) session.getAttribute("columnas");
        Integer intentos = (Integer) session.getAttribute("intentosRestantes");

        //recuperar la coordenada en el formato adecuado
        String[] partes = coordenada.trim().split("\\s+");
        int f = Integer.parseInt(partes[0])-1;
        int c = Integer.parseInt(partes[1])-1;

        Bloque bloqueActual = matriz[f][c];

        if(bloqueActual.isTieneBomba()){
            bloqueActual.setEstado("bomba");
            intentos--;
            session.setAttribute("intentosRestantes", intentos);

            if(intentos==0){
                model.addAttribute("msg","Usted ha perdido el juego!");

            }

        } else if (bloqueActual.getBombasAlrededor()>0) {
            bloqueActual.setEstado("descubierto");
        }else {
            revelarCascada(f,c,matriz,filas,columnas);

        }

        if (verificarVictoria(matriz,filas,columnas)){
            model.addAttribute("msg", "Usted ha ganado el juego!");
        }

        session.setAttribute("matriz", matriz);
        model.addAttribute("matriz", matriz);
        return "juego";


    }

    private void revelarCascada(int f, int c, Bloque[][] matriz, int filas, int columnas){
        //caso fuera de límites
        if(f<0 || f>=filas || c<0 || c>=columnas)return;
        Bloque bloque = matriz[f][c];

        //ya esta descubierto
        if(!bloque.getEstado().equals("noDescubierto") || bloque.isTieneBomba())return;

        //descubre la parcela
        bloque.setEstado("descubierto");

        //si no tiene bombas alrededor, expandir a los 8 alrededor
        if (bloque.getBombasAlrededor() == 0){
            for (int i = -1; i <= 1 ; i++) {
                for (int j = -1; j <=1 ; j++) {
                    if (i==0 && j==0) continue;
                    revelarCascada(f+i, c+j, matriz, filas, columnas);
                }

            }
        }

    }


    private boolean verificarVictoria(Bloque[][] matriz, int filas, int columnas){
        for (int i = 0; i < filas; i++) {
            for (int j = 0; j < columnas; j++) {
                if (!matriz[i][j].isTieneBomba() && matriz[i][j].getEstado().equals("noDescubierto")) {
                    return false;
                }
            }
        }
        return true;
    }


}
