# 📚 ÍNDICE DE RECURSOS - Sistema de Gestión de Hotel

## 🎯 Descripción General

Este es un nuevo laboratorio de práctica para **Spring Framework** basado en un **Sistema de Gestión de Hotel**. Es similar al laboratorio de GameShop pero con un dominio completamente diferente para que practiques y refuerces los conceptos.

---

## 📁 Archivos Incluidos

### 1. **hotel_management.sql** 
- **Descripción:** Base de datos completa lista para importar en MySQL Workbench
- **Contenido:** Tablas con datos de ejemplo (cadenas hoteleras, hoteles, habitaciones, servicios, reservas, usuarios)
- **Uso:** Importar en MySQL antes de iniciar el laboratorio
- **Compatibilidad:** MySQL 8.0+

### 2. **LAB1_HOTEL_2024.md**
- **Descripción:** Enunciado completo del laboratorio
- **Contenido:**
  - Información general (duración, modalidad)
  - Descripción del problema
  - Diagrama de base de datos
  - 9 ejercicios obligatorios (21 puntos totales)
  - 2 ejercicios bonus (2 puntos extra)
  - Estructura de proyecto esperada
  - Configuración de application.properties
- **Páginas:** 6-7 páginas
- **Importante:** Lee esto primero

### 3. **GUIA_IMPLEMENTACION_HOTEL.md**
- **Descripción:** Guía práctica con ejemplos de código
- **Contenido:**
  - Ejemplos de entidades (CadenasHoteleras, Hoteles, TiposHabitacion)
  - Ejemplos de repositorios
  - Ejemplos completos de controladores
  - Ejemplos de templates Thymeleaf
  - 5 templates HTML listos para usar
- **Páginas:** 15-20 páginas
- **Importancia:** Copia y adapta estos ejemplos

### 4. **FAQ_TROUBLESHOOTING.md**
- **Descripción:** Preguntas frecuentes y soluciones a problemas
- **Contenido:**
  - 10 preguntas frecuentes
  - 10 errores comunes y soluciones
  - Checklist de verificación
  - Recursos útiles
  - Comandos MySQL
- **Páginas:** 8-10 páginas
- **Uso:** Consulta cuando tengas problemas

### 5. **CHEAT_SHEET.md**
- **Descripción:** Referencia rápida de código y comandos
- **Contenido:**
  - Estructura de archivos necesarios
  - Anotaciones JPA rápidas
  - Anotaciones Controller rápidas
  - HTML Thymeleaf rápido
  - Bootstrap classes comunes
  - Atajos de teclado
  - Tablas de errores comunes
  - Estructura básica de clases
- **Páginas:** 6-8 páginas
- **Uso:** Referencia mientras codificas

---

## 🚀 Cómo Empezar

### Paso 1: Importar Base de Datos
```bash
1. Abre MySQL Workbench
2. File → Open SQL Script
3. Selecciona hotel_management.sql
4. Ejecuta (Ctrl+Shift+Enter)
```

### Paso 2: Leer el Enunciado
- Abre `LAB1_HOTEL_2024.md`
- Lee completamente
- Entiende los 9 ejercicios

### Paso 3: Crear el Proyecto Spring
```bash
1. New Project → Spring Boot Starter
2. Nombre: Hospital_Lab1
3. Package: pe.edu.pucp.tics.lab
4. Dependencias: Spring Web, Spring Data JPA, MySQL Driver, Thymeleaf
```

### Paso 4: Implementar
- Copia las estructuras de `GUIA_IMPLEMENTACION_HOTEL.md`
- Adapta a tu código
- Sigue los 9 ejercicios del enunciado

### Paso 5: Debug si Necesitas
- Consulta `FAQ_TROUBLESHOOTING.md`
- Usa `CHEAT_SHEET.md` como referencia

---

## 📊 Comparativa: GameShop vs Hotel

| Aspecto | GameShop | Hotel |
|---------|----------|-------|
| **Tablas Principales** | Distribuidoras, Juegos | Cadenas Hoteleras, Hoteles |
| **Ordenamiento 1** | Nombre (A-Z) | Nombre (A-Z) |
| **Ordenamiento 2** | Precio (menor a mayor) | Calificación (mayor a menor) |
| **Relaciones** | Juego ↔ Distribuidor | Hotel ↔ Cadena |
| **Campos Especiales** | Precio (double) | Calificación (decimal), Estrellas |
| **Complejidad** | Media | Media-Alta (más campos) |

---

## 📝 Estructura de Directorios

```
hotel_lab/
├── src/main/
│   ├── java/pe/edu/pucp/tics/lab/
│   │   ├── controller/
│   │   │   ├── CadenasHotelerasController.java
│   │   │   └── HotelesController.java
│   │   ├── entity/
│   │   │   ├── CadenasHoteleras.java
│   │   │   ├── Hoteles.java
│   │   │   └── TiposHabitacion.java
│   │   ├── repository/
│   │   │   ├── CadenasHotelerasRepository.java
│   │   │   ├── HotelesRepository.java
│   │   │   └── TiposHabitacionRepository.java
│   │   └── Lab1Application.java
│   └── resources/
│       ├── templates/
│       │   ├── cadenas/
│       │   │   ├── lista.html
│       │   │   ├── nuevo.html
│       │   │   └── editar.html
│       │   └── hoteles/
│       │       ├── lista.html
│       │       └── editar.html
│       └── application.properties
└── pom.xml
```

---

## 🎓 Temas Evaluados

Este laboratorio evalúa:

1. **Spring Framework**
   - Controllers (@Controller, @RequestMapping, @GetMapping, @PostMapping)
   - Dependency Injection (@Autowired)
   - Model y redirecciones

2. **Spring Data JPA**
   - Entidades (@Entity, @Table, @Column, @Id)
   - Repositorios (JpaRepository)
   - Métodos de consulta personalizados

3. **Thymeleaf**
   - Plantillas HTML
   - Variables con th:text
   - Iteraciones con th:each
   - Formularios con th:action, th:object, th:field
   - Condicionales th:if
   - URLs dinámicas th:href

4. **DataBinding**
   - @ModelAttribute para binding automático
   - Relaciones ManyToOne
   - Dropdowns con datos dinámicos

5. **Bootstrap CSS**
   - Estructura de páginas
   - Formularios
   - Tablas
   - Botones y colores

---

## 💡 Consejos Importantes

### Para no Perder Puntos
- ✅ Respeta la estructura de directorios (5 puntos)
- ✅ Lee TODO el enunciado antes de empezar
- ✅ Usa los nombres exactos para URL y métodos
- ✅ Asegúrate de que los datos se ordenen correctamente
- ✅ Prueba los botones Editar, Guardar, Cancelar

### Diferencias Clave con GameShop
- Hotel tiene **más campos** que GameShop
- Hotel tiene **calificación decimal** (no precio doble simple)
- Hotel ordena por **calificación descendente** (no precio ascendente)
- Hotel tiene **relación con dropdown** (Cadena Hotelera)

### Si Tienes Problemas
1. Revisa `FAQ_TROUBLESHOOTING.md`
2. Verifica `CHEAT_SHEET.md`
3. Consulta con tu grupo
4. Pregunta al profesor en clase

---

## 🔗 Recursos Externos

- [Spring Boot Official Docs](https://spring.io/projects/spring-boot)
- [Spring Data JPA Guide](https://spring.io/projects/spring-data-jpa)
- [Thymeleaf Official](https://www.thymeleaf.org/)
- [Bootstrap 5 Docs](https://getbootstrap.com/docs/5.0/)
- [MySQL Workbench Tutorial](https://dev.mysql.com/doc/workbench/en/)

---

## 📋 Checklist Antes de Entregar

- [ ] Base de datos importada en MySQL
- [ ] Proyecto Spring Boot creado
- [ ] Todas las entidades implementadas
- [ ] Todos los repositorios implementados
- [ ] Todos los controladores implementados
- [ ] Todos los templates creados
- [ ] Los 9 ejercicios completados
- [ ] Se ordenan datos correctamente
- [ ] Botones Editar/Guardar/Cancelar funcionan
- [ ] Estructura de directorios es correcta
- [ ] Código compila sin errores

---

## 🏆 Desglose de Puntos

| Ejercicio | Puntos | Tema |
|-----------|--------|------|
| 1 | 2 | Crear Entidad y Repositorio (Cadenas) |
| 2 | 2 | Listar y Template (Cadenas) |
| 3 | 2 | Crear (Cadenas) |
| 4 | 3 | Editar (Cadenas) |
| 5 | 2 | Guardar (Cadenas) |
| 6 | 1 | Crear Entidades (Hoteles, Tipos) |
| 7 | 2 | Listar y Template (Hoteles) |
| 8 | 4 | Editar con Dropdown (Hoteles) |
| 9 | 2 | Guardar (Hoteles) |
| **Estructura** | **-5** | **Penalización si no respeta** |
| **Bonus 10** | +1 | Eliminar Cadena |
| **Bonus 11** | +1 | Eliminar Hotel |
| **Total** | **20 + 2** | **Puntos posibles** |

---

## 📞 Soporte

Si tienes problemas:

1. **Revisar documentación incluida** (FAQ, Cheat Sheet, Guía)
2. **Consultar con tu grupo** (es trabajo grupal)
3. **Revisar consola de Spring Boot** (errores específicos)
4. **Preguntar al profesor** en horario de clase

---

**¡Listo para empezar? Buena suerte! 🏨🚀**

---

**Creado:** Abril 2024  
**Para:** Estudiantes de PUCP - Ingeniería en Telecomunicaciones  
**Curso:** Gestión de Servicios de TICS [TEL137]
