# GUÍA DE IMPLEMENTACIÓN - Sistema de Gestión de Hotel

## 1. ENTIDADES (Entity Classes)

### 1.1 CadenasHoteleras.java
```java
package pe.edu.pucp.tics.lab.entity;

import javax.persistence.*;

@Entity
@Table(name = "cadenas_hoteleras")
public class CadenasHoteleras {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idcadena")
    private Integer idcadena;
    
    @Column(name = "nombre")
    private String nombre;
    
    @Column(name = "pais_origen")
    private String paisOrigen;
    
    @Column(name = "anio_fundacion")
    private Integer anioFundacion;
    
    @Column(name = "sitio_web")
    private String sitioWeb;
    
    // Constructores
    public CadenasHoteleras() {}
    
    public CadenasHoteleras(String nombre, String paisOrigen, Integer anioFundacion, String sitioWeb) {
        this.nombre = nombre;
        this.paisOrigen = paisOrigen;
        this.anioFundacion = anioFundacion;
        this.sitioWeb = sitioWeb;
    }
    
    // Getters y Setters
    public Integer getIdcadena() {
        return idcadena;
    }
    
    public void setIdcadena(Integer idcadena) {
        this.idcadena = idcadena;
    }
    
    public String getNombre() {
        return nombre;
    }
    
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }
    
    public String getPaisOrigen() {
        return paisOrigen;
    }
    
    public void setPaisOrigen(String paisOrigen) {
        this.paisOrigen = paisOrigen;
    }
    
    public Integer getAnioFundacion() {
        return anioFundacion;
    }
    
    public void setAnioFundacion(Integer anioFundacion) {
        this.anioFundacion = anioFundacion;
    }
    
    public String getSitioWeb() {
        return sitioWeb;
    }
    
    public void setSitioWeb(String sitioWeb) {
        this.sitioWeb = sitioWeb;
    }
}
```

### 1.2 Hoteles.java (con relaciones)
```java
package pe.edu.pucp.tics.lab.entity;

import javax.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "hoteles")
public class Hoteles {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idhotel")
    private Integer idhotel;
    
    @Column(name = "nombre")
    private String nombre;
    
    @Column(name = "direccion")
    private String direccion;
    
    @Column(name = "ciudad")
    private String ciudad;
    
    @Column(name = "pais")
    private String pais;
    
    @Column(name = "telefono")
    private String telefono;
    
    @Column(name = "email")
    private String email;
    
    @Column(name = "calificacion")
    private BigDecimal calificacion;
    
    @Column(name = "estrellas")
    private Integer estrellas;
    
    // Relación con CadenasHoteleras
    @ManyToOne
    @JoinColumn(name = "idcadena", referencedColumnName = "idcadena")
    private CadenasHoteleras cadena;
    
    // Constructores
    public Hoteles() {}
    
    public Hoteles(String nombre, String direccion, String ciudad, String pais,
                   String telefono, String email, BigDecimal calificacion, 
                   Integer estrellas, CadenasHoteleras cadena) {
        this.nombre = nombre;
        this.direccion = direccion;
        this.ciudad = ciudad;
        this.pais = pais;
        this.telefono = telefono;
        this.email = email;
        this.calificacion = calificacion;
        this.estrellas = estrellas;
        this.cadena = cadena;
    }
    
    // Getters y Setters
    public Integer getIdhotel() {
        return idhotel;
    }
    
    public void setIdhotel(Integer idhotel) {
        this.idhotel = idhotel;
    }
    
    public String getNombre() {
        return nombre;
    }
    
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }
    
    public String getDireccion() {
        return direccion;
    }
    
    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }
    
    public String getCiudad() {
        return ciudad;
    }
    
    public void setCiudad(String ciudad) {
        this.ciudad = ciudad;
    }
    
    public String getPais() {
        return pais;
    }
    
    public void setPais(String pais) {
        this.pais = pais;
    }
    
    public String getTelefono() {
        return telefono;
    }
    
    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }
    
    public String getEmail() {
        return email;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public BigDecimal getCalificacion() {
        return calificacion;
    }
    
    public void setCalificacion(BigDecimal calificacion) {
        this.calificacion = calificacion;
    }
    
    public Integer getEstrellas() {
        return estrellas;
    }
    
    public void setEstrellas(Integer estrellas) {
        this.estrellas = estrellas;
    }
    
    public CadenasHoteleras getCadena() {
        return cadena;
    }
    
    public void setCadena(CadenasHoteleras cadena) {
        this.cadena = cadena;
    }
}
```

### 1.3 TiposHabitacion.java
```java
package pe.edu.pucp.tics.lab.entity;

import javax.persistence.*;

@Entity
@Table(name = "tipos_habitacion")
public class TiposHabitacion {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idtipo")
    private Integer idtipo;
    
    @Column(name = "nombre")
    private String nombre;
    
    @Column(name = "descripcion")
    private String descripcion;
    
    @Column(name = "capacidad")
    private Integer capacidad;
    
    // Constructores y Getters/Setters
    public TiposHabitacion() {}
    
    public Integer getIdtipo() {
        return idtipo;
    }
    
    public void setIdtipo(Integer idtipo) {
        this.idtipo = idtipo;
    }
    
    public String getNombre() {
        return nombre;
    }
    
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }
    
    public String getDescripcion() {
        return descripcion;
    }
    
    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }
    
    public Integer getCapacidad() {
        return capacidad;
    }
    
    public void setCapacidad(Integer capacidad) {
        this.capacidad = capacidad;
    }
}
```

---

## 2. REPOSITORIOS (Repository Interfaces)

### 2.1 CadenasHotelerasRepository.java
```java
package pe.edu.pucp.tics.lab.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import pe.edu.pucp.tics.lab.entity.CadenasHoteleras;
import java.util.List;

@Repository
public interface CadenasHotelerasRepository extends JpaRepository<CadenasHoteleras, Integer> {
    List<CadenasHoteleras> findAllByOrderByNombreAsc();
}
```

### 2.2 HotelesRepository.java
```java
package pe.edu.pucp.tics.lab.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import pe.edu.pucp.tics.lab.entity.Hoteles;
import java.util.List;

@Repository
public interface HotelesRepository extends JpaRepository<Hoteles, Integer> {
    List<Hoteles> findAllByOrderByCalificacionDesc();
}
```

### 2.3 TiposHabitacionRepository.java
```java
package pe.edu.pucp.tics.lab.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import pe.edu.pucp.tics.lab.entity.TiposHabitacion;

@Repository
public interface TiposHabitacionRepository extends JpaRepository<TiposHabitacion, Integer> {
}
```

---

## 3. CONTROLADORES (Controller Classes)

### 3.1 CadenasHotelerasController.java
```java
package pe.edu.pucp.tics.lab.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import pe.edu.pucp.tics.lab.entity.CadenasHoteleras;
import pe.edu.pucp.tics.lab.repository.CadenasHotelerasRepository;
import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/cadenas")
public class CadenasHotelerasController {
    
    @Autowired
    private CadenasHotelerasRepository cadenasRepository;
    
    // Ejercicio 2: Listar Cadenas
    @GetMapping("/lista")
    public String listaCadenas(Model model) {
        List<CadenasHoteleras> cadenas = cadenasRepository.findAllByOrderByNombreAsc();
        model.addAttribute("cadenas", cadenas);
        return "cadenas/lista";
    }
    
    // Ejercicio 3: Ir a crear nueva cadena
    @GetMapping("/nuevo")
    public String nuevaCadena(Model model) {
        model.addAttribute("cadena", new CadenasHoteleras());
        return "cadenas/nuevo";
    }
    
    // Ejercicio 4: Ir a editar cadena
    @GetMapping("/editar/{id}")
    public String editarCadena(@PathVariable Integer id, Model model) {
        Optional<CadenasHoteleras> cadena = cadenasRepository.findById(id);
        if (cadena.isPresent()) {
            model.addAttribute("cadena", cadena.get());
            return "cadenas/editar";
        }
        return "redirect:/cadenas/lista";
    }
    
    // Ejercicio 5: Guardar Cadena (POST - para crear y editar)
    @PostMapping("/guardar")
    public String guardarCadena(@ModelAttribute CadenasHoteleras cadena) {
        cadenasRepository.save(cadena);
        return "redirect:/cadenas/lista";
    }
    
    // BONUS: Eliminar Cadena
    @GetMapping("/eliminar/{id}")
    public String eliminarCadena(@PathVariable Integer id) {
        cadenasRepository.deleteById(id);
        return "redirect:/cadenas/lista";
    }
}
```

### 3.2 HotelesController.java
```java
package pe.edu.pucp.tics.lab.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import pe.edu.pucp.tics.lab.entity.Hoteles;
import pe.edu.pucp.tics.lab.repository.*;
import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/hoteles")
public class HotelesController {
    
    @Autowired
    private HotelesRepository hotelesRepository;
    
    @Autowired
    private CadenasHotelerasRepository cadenasRepository;
    
    @Autowired
    private TiposHabitacionRepository tiposRepository;
    
    // Ejercicio 7: Listar Hoteles ordenados por calificación
    @GetMapping("/lista")
    public String listaHoteles(Model model) {
        List<Hoteles> hoteles = hotelesRepository.findAllByOrderByCalificacionDesc();
        model.addAttribute("hoteles", hoteles);
        return "hoteles/lista";
    }
    
    // Ejercicio 8: Editar Hotel
    @GetMapping("/editar/{id}")
    public String editarHotel(@PathVariable Integer id, Model model) {
        Optional<Hoteles> hotel = hotelesRepository.findById(id);
        if (hotel.isPresent()) {
            model.addAttribute("hotel", hotel.get());
            model.addAttribute("cadenas", cadenasRepository.findAll());
            model.addAttribute("tipos", tiposRepository.findAll());
            return "hoteles/editar";
        }
        return "redirect:/hoteles/lista";
    }
    
    // Ejercicio 9: Guardar Hotel
    @PostMapping("/guardar")
    public String guardarHotel(@ModelAttribute Hoteles hotel) {
        hotelesRepository.save(hotel);
        return "redirect:/hoteles/lista";
    }
    
    // BONUS: Eliminar Hotel
    @GetMapping("/eliminar/{id}")
    public String eliminarHotel(@PathVariable Integer id) {
        hotelesRepository.deleteById(id);
        return "redirect:/hoteles/lista";
    }
}
```

---

## 4. TEMPLATES THYMELEAF (HTML)

### 4.1 cadenas/lista.html
```html
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cadenas Hoteleras</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">🏨 Sistema Hotel</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="/cadenas/lista">Cadenas</a></li>
                    <li class="nav-item"><a class="nav-link" href="/hoteles/lista">Hoteles</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="row mb-4">
            <div class="col-md-8">
                <h2>Cadenas Hoteleras</h2>
            </div>
            <div class="col-md-4 text-end">
                <a href="/cadenas/nuevo" class="btn btn-primary">Nueva Cadena</a>
            </div>
        </div>

        <table class="table table-striped table-hover">
            <thead class="table-dark">
                <tr>
                    <th>#</th>
                    <th>Nombre</th>
                    <th>País Origen</th>
                    <th>Año Fundación</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <tr th:each="cadena, iter : ${cadenas}">
                    <td th:text="${iter.count}"></td>
                    <td th:text="${cadena.nombre}"></td>
                    <td th:text="${cadena.paisOrigen}"></td>
                    <td th:text="${cadena.anioFundacion}"></td>
                    <td>
                        <a th:href="@{/cadenas/editar/{id}(id=${cadena.idcadena})}" 
                           class="btn btn-sm btn-primary">Editar</a>
                        <a th:href="@{/cadenas/eliminar/{id}(id=${cadena.idcadena})}" 
                           class="btn btn-sm btn-danger" 
                           onclick="return confirm('¿Está seguro de eliminar?')">Eliminar</a>
                    </td>
                </tr>
            </tbody>
        </table>

        <div th:if="${cadenas.isEmpty()}" class="alert alert-info">
            No hay cadenas registradas
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

### 4.2 cadenas/nuevo.html
```html
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nueva Cadena</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">🏨 Sistema Hotel</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="/cadenas/lista">Cadenas</a></li>
                    <li class="nav-item"><a class="nav-link" href="/hoteles/lista">Hoteles</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <h2>Nueva Cadena Hotelera</h2>
                <form th:action="@{/cadenas/guardar}" method="post" th:object="${cadena}">
                    <div class="mb-3">
                        <label for="nombre" class="form-label">Nombre</label>
                        <input type="text" class="form-control" id="nombre" 
                               th:field="*{nombre}" placeholder="Nombre de la cadena" maxlength="60">
                    </div>
                    <div class="mb-3">
                        <label for="paisOrigen" class="form-label">País Origen</label>
                        <input type="text" class="form-control" id="paisOrigen" 
                               th:field="*{paisOrigen}" placeholder="País de origen">
                    </div>
                    <div class="mb-3">
                        <label for="anioFundacion" class="form-label">Año Fundación</label>
                        <input type="number" class="form-control" id="anioFundacion" 
                               th:field="*{anioFundacion}" placeholder="Ej: 1927" min="1800">
                    </div>
                    <div class="mb-3">
                        <label for="sitioWeb" class="form-label">Sitio Web</label>
                        <input type="url" class="form-control" id="sitioWeb" 
                               th:field="*{sitioWeb}" placeholder="https://ejemplo.com">
                    </div>
                    <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-primary">Guardar</button>
                        <a href="/cadenas/lista" class="btn btn-danger">Cancelar</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

### 4.3 cadenas/editar.html
```html
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar Cadena</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">🏨 Sistema Hotel</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="/cadenas/lista">Cadenas</a></li>
                    <li class="nav-item"><a class="nav-link" href="/hoteles/lista">Hoteles</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <h2>Editar Cadena Hotelera</h2>
                <form th:action="@{/cadenas/guardar}" method="post" th:object="${cadena}">
                    <input type="hidden" th:field="*{idcadena}">
                    
                    <div class="mb-3">
                        <label for="nombre" class="form-label">Nombre</label>
                        <input type="text" class="form-control" id="nombre" 
                               th:field="*{nombre}" placeholder="Nombre de la cadena" maxlength="60">
                    </div>
                    <div class="mb-3">
                        <label for="paisOrigen" class="form-label">País Origen</label>
                        <input type="text" class="form-control" id="paisOrigen" 
                               th:field="*{paisOrigen}" placeholder="País de origen">
                    </div>
                    <div class="mb-3">
                        <label for="anioFundacion" class="form-label">Año Fundación</label>
                        <input type="number" class="form-control" id="anioFundacion" 
                               th:field="*{anioFundacion}" placeholder="Ej: 1927" min="1800">
                    </div>
                    <div class="mb-3">
                        <label for="sitioWeb" class="form-label">Sitio Web</label>
                        <input type="url" class="form-control" id="sitioWeb" 
                               th:field="*{sitioWeb}" placeholder="https://ejemplo.com">
                    </div>
                    <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-primary">Guardar</button>
                        <a href="/cadenas/lista" class="btn btn-danger">Cancelar</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

### 4.4 hoteles/lista.html
```html
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lista de Hoteles</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">🏨 Sistema Hotel</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="/cadenas/lista">Cadenas</a></li>
                    <li class="nav-item"><a class="nav-link" href="/hoteles/lista">Hoteles</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="row mb-4">
            <div class="col-md-8">
                <h2>Hoteles</h2>
            </div>
            <div class="col-md-4 text-end">
                <a href="/hoteles/nuevo" class="btn btn-primary">Nuevo Hotel</a>
            </div>
        </div>

        <table class="table table-striped table-hover">
            <thead class="table-dark">
                <tr>
                    <th>#</th>
                    <th>Nombre</th>
                    <th>Ciudad</th>
                    <th>Calificación</th>
                    <th>⭐ Estrellas</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <tr th:each="hotel, iter : ${hoteles}">
                    <td th:text="${iter.count}"></td>
                    <td th:text="${hotel.nombre}"></td>
                    <td th:text="${hotel.ciudad}"></td>
                    <td>
                        <span class="badge bg-success" th:text="${#numbers.formatDecimal(hotel.calificacion, 1, 2)}"></span>
                    </td>
                    <td th:text="${hotel.estrellas}"></td>
                    <td>
                        <a th:href="@{/hoteles/editar/{id}(id=${hotel.idhotel})}" 
                           class="btn btn-sm btn-primary">Editar</a>
                        <a th:href="@{/hoteles/eliminar/{id}(id=${hotel.idhotel})}" 
                           class="btn btn-sm btn-danger"
                           onclick="return confirm('¿Está seguro de eliminar?')">Eliminar</a>
                    </td>
                </tr>
            </tbody>
        </table>

        <div th:if="${hoteles.isEmpty()}" class="alert alert-info">
            No hay hoteles registrados
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

### 4.5 hoteles/editar.html
```html
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar Hotel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">🏨 Sistema Hotel</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="/cadenas/lista">Cadenas</a></li>
                    <li class="nav-item"><a class="nav-link" href="/hoteles/lista">Hoteles</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <h2>Editar Hotel</h2>
                <form th:action="@{/hoteles/guardar}" method="post" th:object="${hotel}">
                    <input type="hidden" th:field="*{idhotel}">
                    
                    <div class="row">
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label for="nombre" class="form-label">Nombre</label>
                                <input type="text" class="form-control" id="nombre" 
                                       th:field="*{nombre}" placeholder="Nombre del hotel">
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label for="ciudad" class="form-label">Ciudad</label>
                                <input type="text" class="form-control" id="ciudad" 
                                       th:field="*{ciudad}" placeholder="Ciudad">
                            </div>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="direccion" class="form-label">Dirección</label>
                        <input type="text" class="form-control" id="direccion" 
                               th:field="*{direccion}" placeholder="Dirección completa">
                    </div>
                    
                    <div class="row">
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label for="pais" class="form-label">País</label>
                                <input type="text" class="form-control" id="pais" 
                                       th:field="*{pais}" placeholder="País">
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label for="telefono" class="form-label">Teléfono</label>
                                <input type="tel" class="form-control" id="telefono" 
                                       th:field="*{telefono}" placeholder="Ej: (511) 2041234">
                            </div>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="email" class="form-label">Email</label>
                        <input type="email" class="form-control" id="email" 
                               th:field="*{email}" placeholder="correo@hotel.com">
                    </div>
                    
                    <div class="row">
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label for="calificacion" class="form-label">Calificación (0-5)</label>
                                <input type="number" class="form-control" id="calificacion" 
                                       th:field="*{calificacion}" placeholder="4.5" min="0" max="5" step="0.1">
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label for="estrellas" class="form-label">Estrellas (1-5)</label>
                                <input type="number" class="form-control" id="estrellas" 
                                       th:field="*{estrellas}" placeholder="5" min="1" max="5">
                            </div>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="cadena" class="form-label">Cadena Hotelera</label>
                        <select class="form-select" id="cadena" th:field="*{cadena}">
                            <option value="">Seleccione una cadena</option>
                            <option th:each="cadena : ${cadenas}" 
                                    th:value="${cadena.idcadena}"
                                    th:text="${cadena.nombre}"></option>
                        </select>
                    </div>
                    
                    <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-primary">Guardar</button>
                        <a href="/hoteles/lista" class="btn btn-danger">Cancelar</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

---

## 5. CONSEJOS IMPORTANTES

### Mapeo de Nombres de Columnas
En Java usamos **camelCase**, pero MySQL usa **snake_case**. Usa `@Column(name = "nombre_columna")`:

```java
@Column(name = "pais_origen")
private String paisOrigen;

@Column(name = "anio_fundacion")
private Integer anioFundacion;
```

### Relaciones One-to-Many en JPA
```java
@ManyToOne
@JoinColumn(name = "idcadena", referencedColumnName = "idcadena")
private CadenasHoteleras cadena;
```

### Ordenamiento en Queries
```java
// Ascendente
List<CadenasHoteleras> findAllByOrderByNombreAsc();

// Descendente
List<Hoteles> findAllByOrderByCalificacionDesc();
```

### Thymeleaf - Iteración en Listas
```html
<tr th:each="cadena, iter : ${cadenas}">
    <td th:text="${iter.count}"></td>  <!-- Número de fila (1, 2, 3...) -->
    <td th:text="${cadena.nombre}"></td>
</tr>
```

### Formato de Números en Thymeleaf
```html
<!-- Formato con 2 decimales -->
<span th:text="${#numbers.formatDecimal(hotel.calificacion, 1, 2)}"></span>

<!-- Salida: 4.70 -->
```

---

**¡Ahora estás listo para desarrollar tu laboratorio!** 🚀
