# CHEAT SHEET - Sistema Hotel

## Estructura Rápida de Archivos Necesarios

```
pe/edu/pucp/tics/lab/
├── controller/
│   ├── CadenasHotelerasController.java
│   └── HotelesController.java
├── entity/
│   ├── CadenasHoteleras.java
│   ├── Hoteles.java
│   └── TiposHabitacion.java
├── repository/
│   ├── CadenasHotelerasRepository.java
│   ├── HotelesRepository.java
│   └── TiposHabitacionRepository.java
└── Lab1Application.java

templates/
├── cadenas/
│   ├── lista.html
│   ├── nuevo.html
│   └── editar.html
└── hoteles/
    ├── lista.html
    └── editar.html
```

---

## Anotaciones JPA Rápidas

```java
// Entidad
@Entity
@Table(name = "nombre_tabla")
public class MiClase {
    
    @Id                                    // Clave primaria
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Integer id;
    
    @Column(name = "columna_nombre")       // Mapea columna
    private String atributo;
    
    @ManyToOne                             // Relación muchos a uno
    @JoinColumn(name = "idrelacion")
    private OtraClase relacion;
}
```

---

## Anotaciones Controller Rápidas

```java
@Controller                    // Marca como controlador
@RequestMapping("/ruta")       // Mapea ruta base
public class MiController {
    
    @Autowired                 // Inyecta dependencia
    private MiRepository repo;
    
    @GetMapping("/lista")      // GET /ruta/lista
    public String lista(Model model) {
        model.addAttribute("datos", repo.findAll());
        return "plantilla";
    }
    
    @PostMapping("/guardar")   // POST /ruta/guardar
    public String guardar(@ModelAttribute MiClase obj) {
        repo.save(obj);
        return "redirect:/ruta/lista";
    }
    
    @GetMapping("/editar/{id}") // GET /ruta/editar/5
    public String editar(@PathVariable Integer id, Model model) {
        Optional<MiClase> obj = repo.findById(id);
        if (obj.isPresent()) {
            model.addAttribute("obj", obj.get());
            return "plantilla";
        }
        return "redirect:/ruta/lista";
    }
    
    @GetMapping("/eliminar/{id}")
    public String eliminar(@PathVariable Integer id) {
        repo.deleteById(id);
        return "redirect:/ruta/lista";
    }
}
```

---

## Repository Rápido

```java
@Repository
public interface MiRepository extends JpaRepository<MiClase, Integer> {
    // Asc = Ascendente, Desc = Descendente
    List<MiClase> findAllByOrderByNombreAsc();      // A-Z
    List<MiClase> findAllByOrderByPrecioDesc();     // Mayor primero
    List<MiClase> findAllByOrderByIdDesc();         // ID descendente
}
```

---

## HTML Thymeleaf Rápido

```html
<!-- Iteración -->
<tr th:each="item, stat : ${items}">
    <td th:text="${stat.count}"></td>              <!-- 1, 2, 3... -->
    <td th:text="${item.nombre}"></td>
</tr>

<!-- Condicionales -->
<div th:if="${items.isEmpty()}">No hay datos</div>
<div th:unless="${items.isEmpty()}">Hay datos</div>

<!-- Formulario -->
<form th:action="@{/ruta/guardar}" method="post" th:object="${objeto}">
    <input type="text" th:field="*{nombre}" />
    <input type="hidden" th:field="*{id}" />
    <button type="submit">Guardar</button>
</form>

<!-- Links -->
<a th:href="@{/ruta/editar/{id}(id=${objeto.id})}">Editar</a>
<a th:href="@{/ruta/eliminar/{id}(id=${objeto.id})}" 
   onclick="return confirm('¿Seguro?')">Eliminar</a>

<!-- Select/Dropdown -->
<select th:field="*{cadena}">
    <option value="">Seleccione</option>
    <option th:each="c : ${cadenas}" 
            th:value="${c.id}"
            th:text="${c.nombre}"></option>
</select>

<!-- Formato números -->
<span th:text="${#numbers.formatDecimal(obj.precio, 1, 2)}"></span>

<!-- Substring -->
<span th:text="${#strings.abbreviate(obj.descripcion, 50)}"></span>
```

---

## Bootstrap Classes Comunes

```html
<!-- Container -->
<div class="container mt-5">       <!-- Con margen top -->
<div class="container-fluid">      <!-- Ancho completo -->

<!-- Rows & Cols -->
<div class="row">
    <div class="col-md-6">         <!-- 50% en medium+ -->
    <div class="col-md-8">         <!-- 67% en medium+ -->

<!-- Buttons -->
<button class="btn btn-primary">   <!-- Azul -->
<button class="btn btn-danger">    <!-- Rojo -->
<button class="btn btn-success">   <!-- Verde -->
<button class="btn btn-secondary"> <!-- Gris -->
<button class="btn btn-sm">        <!-- Pequeño -->

<!-- Tables -->
<table class="table table-striped table-hover">
    <thead class="table-dark">
    <tbody>

<!-- Forms -->
<div class="mb-3">                 <!-- Margen abajo -->
    <label class="form-label">
    <input class="form-control" />
    <select class="form-select" />

<!-- Nav -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">

<!-- Badges -->
<span class="badge bg-success">   <!-- Verde -->
<span class="badge bg-danger">    <!-- Rojo -->

<!-- Alerts -->
<div class="alert alert-info">    <!-- Azul info -->
<div class="alert alert-danger">  <!-- Rojo peligro -->
```

---

## Atajos Importantes

### IntelliJ
- **Ctrl + Shift + O** - Organizar imports
- **Alt + Enter** - Sugerencias rápidas
- **Ctrl + Alt + L** - Formatear código
- **Ctrl + D** - Duplicar línea
- **Ctrl + Shift + Enter** - Autocompletar

### MySQL Workbench
- **Ctrl + Shift + Enter** - Ejecutar script
- **Ctrl + B** - Beautify (formatear)

### Firefox/Chrome
- **F12** - Abrir developer tools
- **Ctrl + Shift + K** - Console
- **Ctrl + Shift + E** - Network

---

## Errores Comunes - Soluciones Rápidas

| Error | Causa | Solución |
|-------|-------|----------|
| No route found | URL mal mapeada | Verifica @GetMapping/@PostMapping |
| BindingException | No pasas objeto al modelo | Agrega `model.addAttribute()` |
| 404 plantilla | Nombre/ruta plantilla incorrecta | Verifica nombres en templates/ |
| SQLException | BD no conecta | Verifica application.properties |
| Null Pointer | Objeto nulo | Verifica if (obj.isPresent()) |
| ClassNotFound | Falta dependencia | Revisa pom.xml |

---

## Passwords Hash (Para usuario prueba)

```
"password123" = 5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5
"password456" = 8d969eef6ecad3c29a3a873fba5f3f1aab87b1526f12246c8f4fb4055a9edd42
"password789" = a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3
```

---

## Queries SQL Útiles

```sql
-- Ver datos
SELECT * FROM cadenas_hoteleras ORDER BY nombre ASC;
SELECT * FROM hoteles ORDER BY calificacion DESC;

-- Contar
SELECT COUNT(*) FROM cadenas_hoteleras;

-- Con JOIN
SELECT h.*, c.nombre as cadena_nombre
FROM hoteles h
JOIN cadenas_hoteleras c ON h.idcadena = c.idcadena;

-- Actualizar
UPDATE cadenas_hoteleras SET nombre = 'Marriott' WHERE idcadena = 1;

-- Eliminar
DELETE FROM cadenas_hoteleras WHERE idcadena = 5;

-- Vaciar tabla (mantiene estructura)
TRUNCATE TABLE cadenas_hoteleras;

-- Resetear auto-increment
ALTER TABLE cadenas_hoteleras AUTO_INCREMENT = 1;
```

---

## Estructura Tabla Básica

```java
@Entity
@Table(name = "nombre")
public class NombreClase {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_nombre")
    private Integer idNombre;
    
    @Column(name = "campo1")
    private String campo1;
    
    @Column(name = "campo2")
    private Integer campo2;
    
    // Constructor vacío obligatorio
    public NombreClase() {}
    
    // Getters y Setters (generados con Alt+Insert en IntelliJ)
    public Integer getIdNombre() { return idNombre; }
    public void setIdNombre(Integer idNombre) { this.idNombre = idNombre; }
    // ... más getters/setters
}
```

---

## Estructura Controlador Básica

```java
@Controller
@RequestMapping("/ruta")
public class RutaController {
    
    @Autowired
    private RutaRepository repo;
    
    @GetMapping("/lista")
    public String lista(Model model) {
        model.addAttribute("items", repo.findAll());
        return "ruta/lista";
    }
    
    @GetMapping("/nuevo")
    public String nuevo(Model model) {
        model.addAttribute("item", new Ruta());
        return "ruta/nuevo";
    }
    
    @GetMapping("/editar/{id}")
    public String editar(@PathVariable Integer id, Model model) {
        Optional<Ruta> item = repo.findById(id);
        if (item.isPresent()) {
            model.addAttribute("item", item.get());
            return "ruta/editar";
        }
        return "redirect:/ruta/lista";
    }
    
    @PostMapping("/guardar")
    public String guardar(@ModelAttribute Ruta item) {
        repo.save(item);
        return "redirect:/ruta/lista";
    }
    
    @GetMapping("/eliminar/{id}")
    public String eliminar(@PathVariable Integer id) {
        repo.deleteById(id);
        return "redirect:/ruta/lista";
    }
}
```

---

## Estructura HTML Básica

```html
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<head>
    <meta charset="UTF-8">
    <title>Título</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-dark bg-primary">
        <div class="container-fluid">
            <span class="navbar-brand">🏨 Sistema</span>
        </div>
    </nav>
    
    <div class="container mt-5">
        <h2>Título</h2>
        <a href="/ruta/nuevo" class="btn btn-primary">Nuevo</a>
        
        <table class="table table-striped">
            <thead class="table-dark">
                <tr><th>Columna1</th><th>Columna2</th></tr>
            </thead>
            <tbody>
                <tr th:each="item : ${items}">
                    <td th:text="${item.campo1}"></td>
                    <td>
                        <a th:href="@{/ruta/editar/{id}(id=${item.id})}" class="btn btn-sm btn-primary">Editar</a>
                        <a th:href="@{/ruta/eliminar/{id}(id=${item.id})}" class="btn btn-sm btn-danger">Eliminar</a>
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
```

---

## Diferencias GameShop vs Hotel

| Aspecto | GameShop | Hotel |
|---------|----------|-------|
| Tabla 1 | Distribuidoras | Cadenas Hoteleras |
| Tabla 2 | Juegos | Hoteles |
| Ordenar Tabla 1 | Por Nombre (A-Z) | Por Nombre (A-Z) |
| Ordenar Tabla 2 | Por Precio (menor) | Por Calificación (mayor) |
| Campo Extra | - | Relación con Cadena |
| URLs | /distribuidoras, /juegos | /cadenas, /hoteles |

---

**¡Usa este cheat sheet como referencia rápida! 🚀**
