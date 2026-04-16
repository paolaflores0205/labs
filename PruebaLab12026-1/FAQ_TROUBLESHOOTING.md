# FAQ y Troubleshooting - Sistema Hotel

## Preguntas Frecuentes

### 1. ¿Cómo configuro la conexión a MySQL en IntelliJ?

1. Ve a **Database** (lado derecho de IntelliJ)
2. Haz clic en el **+** y selecciona **Data Source**
3. Elige **MySQL** 
4. Ingresa:
   - **Name:** hotel_management
   - **Host:** localhost
   - **Port:** 3306
   - **User:** root
   - **Password:** (dejarlo vacío o tu contraseña)
5. Haz clic en **Test Connection**

---

### 2. ¿Por qué no puedo conectar a la base de datos?

**Error más común:** `Could not create connection to database server`

**Solución:**
```
1. Verifica que MySQL esté corriendo:
   - Windows: Abre Services y busca MySQL
   - Mac: System Preferences → MySQL
   - Linux: sudo systemctl status mysql

2. Verifica las credenciales en application.properties:
   spring.datasource.url=jdbc:mysql://localhost:3306/hotel_management
   spring.datasource.username=root
   spring.datasource.password=

3. Verifica que el driver esté incluido en pom.xml:
   <dependency>
       <groupId>mysql</groupId>
       <artifactId>mysql-connector-java</artifactId>
       <version>8.0.20</version>
   </dependency>
```

---

### 3. ¿Cómo importo la base de datos SQL en MySQL?

**Opción 1: Usando MySQL Workbench**
```
1. Abre MySQL Workbench
2. Haz clic en File → Open SQL Script
3. Selecciona el archivo hotel_management.sql
4. Haz clic en "Run" o ejecuta con Ctrl+Shift+Enter
```

**Opción 2: Usando línea de comandos**
```bash
mysql -u root -p < C:/ruta/hotel_management.sql
(Presiona Enter y luego ingresa tu contraseña)
```

**Opción 3: Desde el terminal de MySQL**
```sql
source C:/ruta/hotel_management.sql;
```

---

### 4. Los datos de la base de datos no se cargan. ¿Qué hago?

**Checklist:**
- [ ] ¿Ejecutaste el archivo SQL?
- [ ] ¿Está correcta la URL en application.properties?
- [ ] ¿El nombre de la base de datos coincide con "hotel_management"?
- [ ] Reinicia la aplicación Spring Boot
- [ ] Verifica en MySQL Workbench que la tabla tiene datos:
  ```sql
  SELECT * FROM cadenas_hoteleras;
  ```

---

### 5. Recibo error "javax.persistence.PersistenceException: No Persistence provider found"

**Solución:**
Asegúrate de que tienes la dependencia correcta en `pom.xml`:
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-data-jpa</artifactId>
</dependency>
```

---

### 6. El formulario no guarda los datos. ¿Por qué?

**Checklist:**
```
1. Verifica que el @PostMapping esté correcto:
   @PostMapping("/guardar")
   public String guardarCadena(@ModelAttribute CadenasHoteleras cadena) {
       cadenasRepository.save(cadena);
       return "redirect:/cadenas/lista";
   }

2. En el HTML, verifica que th:action sea correcto:
   <form th:action="@{/cadenas/guardar}" method="post" th:object="${cadena}">

3. Los campos de input deben tener th:field:
   <input type="text" th:field="*{nombre}" />
   
4. Revisa la consola de Spring Boot para errores

5. Verifica en MySQL que realmente se insertó:
   SELECT * FROM cadenas_hoteleras;
```

---

### 7. ¿Cómo hago que el formulario de edición muestre los datos actuales?

**Respuesta:** Debes pasar el objeto desde el controlador:
```java
@GetMapping("/editar/{id}")
public String editarCadena(@PathVariable Integer id, Model model) {
    Optional<CadenasHoteleras> cadena = cadenasRepository.findById(id);
    if (cadena.isPresent()) {
        model.addAttribute("cadena", cadena.get());  // ← IMPORTANTE
        return "cadenas/editar";
    }
    return "redirect:/cadenas/lista";
}
```

Y en el HTML necesitas un campo oculto para enviar el ID:
```html
<input type="hidden" th:field="*{idcadena}">
```

---

### 8. Los botones Editar y Eliminar no funcionan

**Problema:** Las URLs no se generan correctamente

**Solución:** Verifica que usas la sintaxis Thymeleaf correcta:
```html
<!-- ✅ CORRECTO -->
<a th:href="@{/cadenas/editar/{id}(id=${cadena.idcadena})}" class="btn btn-primary">Editar</a>

<!-- ❌ INCORRECTO -->
<a href="/cadenas/editar/${cadena.idcadena}" class="btn btn-primary">Editar</a>
```

---

### 9. ¿Cómo ordeno los resultados en orden descendente?

**En el Repositorio:**
```java
// Ascendente (A-Z, menor a mayor)
List<CadenasHoteleras> findAllByOrderByNombreAsc();

// Descendente (Z-A, mayor a menor)
List<Hoteles> findAllByOrderByCalificacionDesc();
```

---

### 10. Necesito un dropdown de Cadenas en el formulario de Hoteles. ¿Cómo lo hago?

**En el Controlador:**
```java
@GetMapping("/editar/{id}")
public String editarHotel(@PathVariable Integer id, Model model) {
    Optional<Hoteles> hotel = hotelesRepository.findById(id);
    if (hotel.isPresent()) {
        model.addAttribute("hotel", hotel.get());
        model.addAttribute("cadenas", cadenasRepository.findAll());  // ← AGREGADO
        return "hoteles/editar";
    }
    return "redirect:/hoteles/lista";
}
```

**En el HTML:**
```html
<div class="mb-3">
    <label for="cadena" class="form-label">Cadena Hotelera</label>
    <select class="form-select" id="cadena" th:field="*{cadena}">
        <option value="">Seleccione una cadena</option>
        <option th:each="cadena : ${cadenas}" 
                th:value="${cadena.idcadena}"
                th:text="${cadena.nombre}"></option>
    </select>
</div>
```

---

## Errores Comunes y Soluciones

### Error: "No route found for POST /cadenas/guardar"

**Causa:** El controlador no está mapeando la ruta POST

**Solución:**
```java
@PostMapping("/guardar")  // ← Asegúrate de que esto existe
public String guardarCadena(@ModelAttribute CadenasHoteleras cadena) {
    cadenasRepository.save(cadena);
    return "redirect:/cadenas/lista";
}
```

---

### Error: "BindingException: Neither BindingResult nor plain target object for bean name 'cadena' available"

**Causa:** No estás pasando el objeto al modelo en el GET

**Solución:**
```java
@GetMapping("/nuevo")
public String nuevaCadena(Model model) {
    model.addAttribute("cadena", new CadenasHoteleras());  // ← IMPORTANTE
    return "cadenas/nuevo";
}
```

---

### Error: "Could not write JSON: Infinite recursion"

**Causa:** Hay referencias circulares entre entidades

**Solución:** Agrega `@JsonIgnore` en las relaciones bidireccionales:
```java
@JsonIgnore
@OneToMany(mappedBy = "cadena")
private List<Hoteles> hoteles;
```

---

### Error: "Hibernate LazyInitializationException"

**Causa:** Intentas acceder a una relación lazy después de cerrar la sesión

**Solución:** Cambia a EAGER loading:
```java
@ManyToOne(fetch = FetchType.EAGER)
@JoinColumn(name = "idcadena")
private CadenasHoteleras cadena;
```

---

## Checklist de Verificación

Antes de entregar, verifica:

### Base de Datos
- [ ] Base de datos creada en MySQL: `hotel_management`
- [ ] Tablas con datos de ejemplo
- [ ] Conexión funcionando en IntelliJ

### Entidades
- [ ] `CadenasHoteleras.java` con @Entity y @Table
- [ ] `Hoteles.java` con @Entity y @ManyToOne
- [ ] `TiposHabitacion.java` con @Entity

### Repositorios
- [ ] `CadenasHotelerasRepository` extends `JpaRepository`
- [ ] `HotelesRepository` extends `JpaRepository`
- [ ] `TiposHabitacionRepository` extends `JpaRepository`
- [ ] Métodos de ordenamiento implementados

### Controladores
- [ ] `CadenasHotelerasController` con todos los métodos GET/POST
- [ ] `HotelesController` con todos los métodos GET/POST
- [ ] Métodos redirigen correctamente

### Templates
- [ ] `cadenas/lista.html` con tabla y datos
- [ ] `cadenas/nuevo.html` con formulario
- [ ] `cadenas/editar.html` con formulario prellenado
- [ ] `hoteles/lista.html` con tabla y datos
- [ ] `hoteles/editar.html` con formulario y select

### Funcionalidades
- [ ] Listar cadenas ordenadas por nombre
- [ ] Crear nueva cadena
- [ ] Editar cadena (datos prellenados)
- [ ] Guardar cadena (crear y editar)
- [ ] Listar hoteles ordenados por calificación
- [ ] Editar hotel con dropdown de cadenas
- [ ] Guardar hotel (crear y editar)

### Estilo y UX
- [ ] Bootstrap aplicado correctamente
- [ ] Botones con colores apropiados (azul editar, rojo eliminar)
- [ ] Navbar con navegación funcionando
- [ ] Confirmación de eliminación
- [ ] Mensajes de error/éxito (opcional)

---

## Recursos Útiles

### Documentación Oficial
- [Spring Boot Docs](https://spring.io/projects/spring-boot)
- [Spring Data JPA](https://spring.io/projects/spring-data-jpa)
- [Thymeleaf](https://www.thymeleaf.org/)
- [Bootstrap 5](https://getbootstrap.com/)

### Comandos MySQL Útiles
```sql
-- Ver todas las bases de datos
SHOW DATABASES;

-- Seleccionar base de datos
USE hotel_management;

-- Ver todas las tablas
SHOW TABLES;

-- Ver estructura de una tabla
DESCRIBE cadenas_hoteleras;

-- Ver todos los datos
SELECT * FROM cadenas_hoteleras;

-- Contar registros
SELECT COUNT(*) FROM cadenas_hoteleras;

-- Eliminar todos los datos (pero mantiene la tabla)
DELETE FROM cadenas_hoteleras;

-- Borrar la base de datos completa
DROP DATABASE hotel_management;
```

---

## ¿Problemas? Aquí está el proceso de debug

1. **Verifica la consola de Spring Boot** - Hay un error allí
2. **Abre el navegador** - ¿Qué error muestra?
3. **Verifica MySQL** - ¿Están los datos?
4. **Revisa el código** - ¿Hay errores de sintaxis?
5. **Compila el proyecto** - Haz clic en "Build" → "Build Project"
6. **Reinicia la aplicación** - A veces ayuda
7. **Pregunta a tu grupo** - El trabajo es grupal

---

**¡Mucho éxito! 🏨**
