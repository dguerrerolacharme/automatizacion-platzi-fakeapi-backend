# prueba-backend — Automatización de Pruebas API con Karate

Proyecto de automatización de pruebas de API REST desarrollado con Karate DSL y JUnit 5, gestionado con Gradle. Cubre las operaciones principales de la API pública Platzi Fake Store API: Categorías, Usuarios, Productos y Filtros de Productos.


## Requisitos Previos

| Herramienta | Versión mínima | 
|-------------|----------------|
| Java JDK | 11 o superior |
| Gradle | 9.3.0 |
| Conexión a Internet | — |


## Estructura del Proyecto

```
prueba-backend/
├── build.gradle                        # Configuración del proyecto y dependencias
├── settings.gradle                     # Nombre del proyecto
├── gradlew / gradlew.bat               # Gradle Wrapper (Linux/Mac y Windows)
├── gradle/wrapper/
│   └── gradle-wrapper.properties       # Versión de Gradle: 9.3.0
└── src/
    └── test/
        ├── java/
        │   └── runners/
        │       └── TestRunner.java      # Punto de entrada de las pruebas (JUnit 5 + Karate)
        └── resources/
            ├── karate-config.js        # Configuración global (baseUrl)
            ├── features/
            │   ├── categorias/
            │   │   └── categorias.feature
            │   ├── usuarios/
            │   │   └── usuarios.feature
            │   ├── productos/
            │   │   └── productos.feature
            │   ├── filtroProductos/
            │   │   └── filtroProductos.feature
            │   └── helper/
            │       ├── crearProducto.feature
            │       └── crearUsuario.feature
            ├── data/
            │   ├── categoriasData.json
            │   ├── productosData.json
            │   ├── usuariosData.json
            │   └── filtroProductosData.json
            └── schemas/
                ├── categoriasSchema.json
                ├── productosSchema.json
                ├── usuariosSchema.json
                └── filtroProductosSchema.json
```

## Configuración

La URL base de la API se define en `src/test/resources/karate-config.js`:

```
function fn() {
    return {
        baseUrl: 'https://api.escuelajs.co/api/v1'
    };
}
```

## Compilación

El proyecto compila automáticamente al ejecutar las pruebas. Si se desea compilar de forma explícita:

**Windows:**

Estando en el directorio del proyecto

```cmd
./gradlew.bat compileTestJava
```

> La primera ejecución descargará Gradle 9.3.0 y las dependencias de Maven Central.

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

Los reportes se generan automáticamente al terminar la ejecución de las pruebas.

#### Ruta de los reportes

build/reports/karate-reports/karate-summary.html

### Cómo abrir el reporte principal

Después de ejecutar `./gradlew test`, abre el archivo en tu navegador

#### Contenido del reporte

**El reporte incluye:**

Resultado de ejecución (pass/fail)
Detalle de cada escenario
Requests y responses
Evidencia de errores




