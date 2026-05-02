# PRUEBA BACKEND - PLATZY FAKE STORE

Proyecto de automatización de pruebas de API REST.

Cubre las operaciones principales de la API pública Platzi Fake Store API: Categorías, Usuarios, Productos y Filtros de Productos.

## Requisitos Previos

| Herramienta | Versión mínima | 
|-------------|----------------|
| Java JDK | 11 o superior |
| Gradle | 9.3.0 |
| Conexión a Internet | — |


## Configuración

La URL base de la API se define en `src/test/resources/karate-config.js`:


## Compilación

El proyecto compila automáticamente al ejecutar las pruebas. Si se desea compilar de forma explícita:


```bash
./gradlew.bat compileTestJava
```
La primera ejecución descargará Gradle 9.3.0 y las dependencias de Maven Central.

## Ejecución de Pruebas

### Ejecutar todas las pruebas

**Windows:**
```cmd
./gradlew.bat test
```

### Ejecutar y forzar re-ejecución (sin caché)

```bash
./gradlew clean test
```

Al finalizar la ejecución, la consola mostrará un resumen con los escenarios pasados y fallidos. El resultado completo queda disponible en los reportes (ver sección siguiente).

---

## Generación de Reportes

Los reportes se generan **automáticamente** al terminar la ejecución de las pruebas.

### Cómo abrir el reporte principal

Después de ejecutar `./gradlew test`, abre el archivo en tu navegador:

```
build/reports/karate-reports/karate-summary.html
```

Este reporte incluye: resumen de escenarios pasados/fallidos, detalle por feature, tiempos de ejecución y timeline.

# Respuestas

## a. ¿Cuáles fueron los principales desafíos? 

Organizar la automatización de forma escalable, el manejo de datos dinámicos y adaptar las validaciones a respuestas variables de la API. También fue clave cubrir correctamente escenarios negativos. 

## b. ¿Qué técnicas de pruebas se usaron y qué enfoque se le dio?

Se usaron pruebas funcionales, positivas/negativas, data-driven y validación de esquemas. El enfoque fue la reutilización y claridad usando Karate + Gherkin. 

## c. ¿Cómo gestionaste la validación de datos y estructura JSON?

Se validó con schemas JSON para la estructura y con match / match contains para datos específicos, además de verificar status codes y consistencia de respuestas. 

## d. ¿Qué aprendizajes obtuviste?

Mejoré en diseño de pruebas API, uso de Karate, manejo de datos dinámicos y aplicación de buenas prácticas, además la capacidad de adaptación de las pruebas basada en las APIs. 