# PONTIFICIA UNIVERSIDAD CATÓLICA DEL PERÚ
## FACULTAD DE CIENCIAS E INGENIERÍA
## INGENIERÍA DE LAS TELECOMUNICACIONES

---

# PRIMER LABORATORIO

**CURSO:** GESTIÓN DE SERVICIOS DE TICS [TEL137]  
**SEMESTRE:** 2024-1  
**TEMA:** Spring Framework, Thymeleaf, Recursos, DataBinding & Spring Data JPA

## Información General

- **Duración:**
  - En el laboratorio: 1 hora y 30 minutos
  - Entrega final: 11:59 pm del miércoles 24/04/2024

- **Modalidad:** Grupal – 8 grupos de 3 alumnos (Grupos aleatorios)
- **Entrega:** Un alumno por grupo subirá la solución al PAIDEIA

**Recomendación:** "Leer todo el documento antes de empezar"

---

## Enunciado

El gerente de una cadena hotelera desea implementar un sistema para administrar sus hoteles, habitaciones y reservas. En esta primera fase del proyecto, se requiere implementar el mantenimiento (CRUD) de la base de datos. El esquema es el siguiente:

### Diagrama de Base de Datos

```
┌─────────────────────┐
│ CADENAS_HOTELERAS   │
├─────────────────────┤
│ idcadena (PK)       │
│ nombre              │
│ pais_origen         │
│ anio_fundacion      │
│ sitio_web           │
└──────────┬──────────┘
           │
           │ (1:N)
           │
┌──────────▼──────────┐    ┌──────────────────┐
│     HOTELES         │───▶│ TIPOS_HABITACION │
├─────────────────────┤    ├──────────────────┤
│ idhotel (PK)        │    │ idtipo (PK)      │
│ nombre              │    │ nombre           │
│ direccion           │    │ descripcion      │
│ ciudad              │    │ capacidad        │
│ pais                │    └──────────────────┘
│ telefono            │
│ email               │
│ calificacion        │
│ estrellas           │
│ idcadena (FK)       │
└──────────┬──────────┘
           │
           │ (1:N)
           │
┌──────────▼──────────────┐    ┌─────────────────────┐
│    HABITACIONES         │    │ SERVICIOS_ADICIONALES│
├─────────────────────────┤    ├─────────────────────┤
│ idhabitacion (PK)       │    │ idservicio (PK)     │
│ numero                  │    │ nombre              │
│ piso                    │    │ descripcion         │
│ precio_noche            │    │ tarifa              │
│ estado                  │    └─────────────────────┘
│ idhotel (FK)            │
│ idtipo (FK)             │
└──────────┬──────────────┘
           │
           │ (1:N)
           │
    ┌──────▼───────┐
    │   RESERVAS   │
    ├──────────────┤
    │ idreserva(PK)│
    │ fecha_entrada│
    │ fecha_salida │
    │ nombre_huesped
    │ email_huesped│
    │ estado       │
    │ total        │
    │ idusuario(FK)│
    │ idhabitacion(FK)
    └──────────────┘
```

**Las tablas objetivo de esta primera etapa son las de CADENAS_HOTELERAS y HOTELES.**

En el **Anexo** se muestra la estructura de `src` que debe tener la aplicación. De no respetar esta estructura **se descontarán 5 puntos**. Realice las modificaciones necesarias en el proyecto base para cumplir con los siguientes requerimientos:

---

## EJERCICIOS

### Ejercicio 1: (2 puntos)

Se necesita implementar los siguientes archivos:

- Implementar la clase entidad **CadenasHoteleras** relacionada a la tabla `cadenas_hoteleras`.
- Implementar la interfaz **CadenasHotelerasRepository** utilizando la entidad anterior.

---

### Ejercicio 2: (2 puntos)

Se necesita mostrar las Cadenas Hoteleras registradas en el sistema. Para esto, implemente en la clase **CadenasHotelerasController** el método **listaCadenas** (método: GET, URL: `"cadenas/lista"`) que muestre en el template `lista.html` la lista de cadenas hoteleras **ordenadas por nombre de forma ascendente**.

Adicionalmente, implemente el template `lista.html` acorde con la siguiente figura:

**Contenido de la tabla:**
- Columna #: número de fila
- Columna Nombre: nombre de la cadena
- Columna País Origen: país de origen
- Columna Año Fundación: año de fundación
- Botón "Editar" (azul)
- Botón "Eliminar" (rojo)

**Nota:** Se debe mostrar un botón "Nueva Cadena" en la parte superior.

---

### Ejercicio 3: (2 puntos)

Se necesita que el administrador pueda añadir nuevas cadenas hoteleras al sistema. Para ello, implemente en la clase **CadenasHotelerasController** el método **nuevaCadena** (método: GET, URL: `"cadenas/nuevo"`) que lleve al template `nuevo.html` para el debido registro.

Adicionalmente, implemente el template `nuevo.html` que muestre un formulario con los campos:
- Nombre (texto, máximo 60 caracteres)
- País Origen (texto)
- Año Fundación (número)
- Sitio Web (URL)

Requisitos:
- El botón **Guardar** debe enviar los datos vía el método POST a la URL `[...]cadenas/guardar`
- El botón **Cancelar** debe llevar al usuario a la Lista de Cadenas

---

### Ejercicio 4: (3 puntos)

Se necesita que el administrador pueda modificar una cadena hotelera que haya sido añadida previamente. Implemente el método **editarCadena** (método: GET, URL: `"cadenas/editar/{id}"`) dentro de la clase **CadenasHotelerasController** que lleve al template `editar.html`.

Implemente el template `editar.html` que muestre un formulario con los campos:
- Nombre (texto)
- País Origen (texto)
- Año Fundación (número)
- Sitio Web (URL)

**Los campos deben estar prellenados con los datos actuales de la cadena.**

Requisitos:
- El botón **Guardar** debe enviar los datos vía el método POST a la URL `[...]cadenas/guardar`
- El botón **Cancelar** debe devolver al usuario a la Lista de Cadenas

---

### Ejercicio 5: (2 puntos)

Para que el botón Guardar funcione correctamente, implemente el método **guardarCadena** dentro de la clase **CadenasHotelerasController**. Este método debe:
- Permitir guardar nuevas cadenas hoteleras
- Permitir modificar cadenas existentes
- Redirigir al usuario al template `lista.html`
- **No se requiere validar los campos**

---

### Ejercicio 6: (1 punto)

Se necesita crear los siguientes archivos para llevar el correcto registro de los hoteles:

- Implementar la clase entidad **Hoteles** relacionada a la tabla `hoteles`.
- Implementar la interfaz **HotelesRepository** utilizando la entidad anterior.
- Implementar la clase entidad **TiposHabitacion** relacionada a la tabla `tipos_habitacion`.
- Implementar la interfaz **TiposHabitacionRepository** utilizando la entidad anterior.

---

### Ejercicio 7: (2 puntos)

Se necesita implementar dentro de la clase **HotelesController** el método **listaHoteles** que muestre en el template `lista.html` la lista de hoteles **ordenados de forma ascendente por calificación (descendente)**.

Implemente el template `lista.html` que muestre una tabla con:
- Columna #: número de fila
- Columna Nombre: nombre del hotel
- Columna Ciudad: ciudad donde se ubica
- Columna Calificación: calificación en estrellas
- Botones "Editar" (azul) y "Eliminar" (rojo)

**Nota:** Se debe mostrar un botón "Nuevo Hotel" en la parte superior.

---

### Ejercicio 8: (4 puntos)

Se necesita que el usuario pueda editar un hotel previamente añadido. Implemente el método **editarHotel** (método: GET, URL: `"hoteles/editar/{id}"`) que lleve al template `editar.html`.

Implemente el template `editar.html` que muestre un formulario con los campos:
- Nombre (texto)
- Dirección (texto)
- Ciudad (texto)
- País (texto)
- Teléfono (tel)
- Email (email)
- Calificación (número decimal 0-5)
- Estrellas (número 1-5)
- Cadena Hotelera (dropdown/select con las cadenas disponibles)

**Los campos deben estar prellenados con los datos actuales del hotel.**

Requisitos:
- El botón **Guardar** debe enviar los datos vía el método POST a la URL `[...]hoteles/guardar`
- El botón **Cancelar** debe devolver al usuario a la Lista de Hoteles

---

### Ejercicio 9: (2 puntos)

Para el correcto funcionamiento del botón Guardar, implemente dentro de la clase **HotelesController** el método **guardarHotel** que:
- Guarde la modificación de cualquiera de los campos del hotel
- Maneje correctamente la relación con la Cadena Hotelera
- Redirija al usuario al template `lista.html`
- **No se requiere validar datos**

---

## BONUS (Puntos Extras)

### Ejercicio 10: (1 punto BONUS)

Implementar el método **eliminarCadena** dentro del controlador que permita eliminar una cadena hotelera con confirmación en el navegador.

### Ejercicio 11: (1 punto BONUS)

Implementar el método **eliminarHotel** dentro del controlador que permita eliminar un hotel con confirmación en el navegador.

---

## ANEXO: Estructura del Proyecto

```
📁 Project
 └─ 📁 src
    └─ 📁 main
       ├─ 📁 java
       │  └─ 📁 pe.edu.pucp.tics.lab
       │     ├─ 📁 controller
       │     │  ├─ CadenasHotelerasController.java
       │     │  └─ HotelesController.java
       │     ├─ 📁 entity
       │     │  ├─ CadenasHoteleras.java
       │     │  ├─ Hoteles.java
       │     │  └─ TiposHabitacion.java
       │     ├─ 📁 repository
       │     │  ├─ CadenasHotelerasRepository.java
       │     │  ├─ HotelesRepository.java
       │     │  └─ TiposHabitacionRepository.java
       │     └─ Lab1Application.java
       │
       └─ 📁 resources
          ├─ 📁 static
          └─ 📁 templates
             ├─ 📁 cadenas
             │  ├─ lista.html
             │  ├─ nuevo.html
             │  └─ editar.html
             ├─ 📁 hoteles
             │  ├─ lista.html
             │  └─ editar.html
             └─ application.properties
```

---

## CONFIGURACIÓN DE application.properties

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/hotel_management
spring.datasource.username=root
spring.datasource.password=
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

spring.jpa.database-platform=org.hibernate.dialect.MySQL8Dialect
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=false

spring.thymeleaf.mode=HTML
```

---

## NOTAS IMPORTANTES

1. **Estructura:** Se penalizará con -5 puntos si la estructura no se respeta.
2. **Relaciones:** Asegúrese de manejar correctamente las relaciones entre tablas en las entidades.
3. **Datos de Ejemplo:** La base de datos se proporciona con datos de ejemplo para probar el sistema.
4. **Validación:** No se requiere validación en esta etapa.
5. **Formato:** Los templates deben ser consistentes y seguir un estilo uniforme.
6. **Ordenamiento:** 
   - Cadenas: Ordenadas por nombre (A-Z)
   - Hoteles: Ordenados por calificación (mayor a menor)

---

## DIFERENCIALES CON EL LAB DE GAMESHOP

| Aspecto | GameShop | Hotel Management |
|---------|----------|------------------|
| Tablas Principales | Distribuidoras, Juegos | Cadenas Hoteleras, Hoteles |
| Relaciones | Juego ↔ Distribuidor, Plataforma | Hotel ↔ Cadena, Hotel ↔ Tipo Habitación |
| Tipos de Datos | Precios (double) | Calificación (decimal 3,2), URLs |
| URLs | /distribuidoras, /juegos | /cadenas, /hoteles |
| Ordenamiento | Nombre (A-Z), Precio (menor) | Nombre (A-Z), Calificación (mayor) |

---

**Fecha de Entrega:** Miércoles 24/04/2024, 11:59 pm

**¡Éxito en tu laboratorio!**
