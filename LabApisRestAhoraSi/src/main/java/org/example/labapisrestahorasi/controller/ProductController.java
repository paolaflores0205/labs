package org.example.labapisrestahorasi.controller;

import org.example.labapisrestahorasi.entity.Product;
import org.example.labapisrestahorasi.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@RestController
@RequestMapping("/product")
public class ProductController {

    final ProductRepository productRepository;

    public ProductController(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    @GetMapping
    public List<Product> listaProductos() {
        return productRepository.findAll();
    }

    //para LISTAR PRODUCTOS
    @GetMapping("/")
    public ResponseEntity<HashMap<String, Object>> listarProductos() {
        HashMap<String, Object> response = new HashMap<>();

        try {
            List<Product> listaProductos = productRepository.findAll();

            response.put("result", "success");
            response.put("listaProductos",listaProductos);
            return ResponseEntity.status(HttpStatus.OK).body(response);
        } catch (Exception e) {
            response.put("result","failure");
            response.put("msg","Error al obtener lista de productos: "+e.getMessage());
            return ResponseEntity.badRequest().body(response);
        }
    }

    //para OBTENER UN PRODUCTO POR ID
    @GetMapping("/{idProduct}")
    public ResponseEntity<HashMap<String, Object>> getProduct(@PathVariable("idProduct") String idProductStr){
        HashMap<String, Object> response = new HashMap<>();
        try{
            int id =Integer.parseInt(idProductStr);
            //verifico que el recurso existe
            Optional<Product> pFound = productRepository.findById(id);
            if(pFound.isEmpty()){
                response.put("result","failure");
                response.put("msg","Producto no encontrado");
                return ResponseEntity.badRequest().body(response);
            }else {
                //si encuentro el producto
                response.put("result","success");
                response.put("productFound",pFound );
                return ResponseEntity.status(HttpStatus.OK).body(response);

            }

        }catch(Exception e){
            response.put("result","failure");
            response.put("msg","Error al obtener producto: "+e.getMessage());
            return ResponseEntity.badRequest().body(response);
        }
    }

    //para CREAR UN PRODUCTO
    @PostMapping("")
    public ResponseEntity<HashMap<String, Object>> guardarProducto(
            @RequestBody Product product,
            @RequestParam(value = "fetchId", required = false) boolean fetchId) {

        HashMap<String, Object> responseJson = new HashMap<>();

        productRepository.save(product);
        if (fetchId) {
            responseJson.put("id", product.getId());
        }
        responseJson.put("result", "created");
        return ResponseEntity.status(HttpStatus.CREATED).body(responseJson);
    }

    // ACTUALIZAR
    @PutMapping(value = { "/"})
    public ResponseEntity<HashMap<String, Object>> actualizar( @RequestBody Product productRecibido ) {

        HashMap<String, Object> response = new HashMap<>();
        //cuando no encuentra el id
        if (productRecibido.getId()==null){
            response.put("result","failure");
            response.put("msg","Se requiere un id");
            return ResponseEntity.badRequest().body(response);
        }

        Optional<Product> existing = productRepository.findById(productRecibido.getId());

        if(existing.isEmpty()){
            response.put("result","failure");
            response.put("msg","Producto no encontrado");
            return ResponseEntity.badRequest().body(response);
        }else {
            productRepository.save(productRecibido);
            response.put("result","success");
            response.put("msg","Producto actualizado exitosamente");
            response.put("product",productRecibido);
            return ResponseEntity.status(HttpStatus.OK).body(response);
        }



    }

    //para BORRAR UN PRODUCTO
    @DeleteMapping("/{id}")
    public ResponseEntity<HashMap<String, Object>> borrar(@PathVariable("id") String idStr){

        try{
            int id = Integer.parseInt(idStr);

            HashMap<String, Object> response = new HashMap<>();

            Optional<Product> byId = productRepository.findById(id);
            if(byId.isPresent()){
                productRepository.deleteById(id);
                response.put("result","success");
            }else{
                response.put("result","failure");
                response.put("msg","el ID enviado no existe");
            }

            return ResponseEntity.ok(response);
        }catch (NumberFormatException e){
            return ResponseEntity.badRequest().body(null);
        }catch (Exception e){
            HashMap<String, Object> response = new HashMap<>();
            response.put("result","failure");
            response.put("msg","No se puede eliminar el producto porque tiene órdenes asociadas");
            return ResponseEntity.status(HttpStatus.CONFLICT).body(response);
        }
    }








}

