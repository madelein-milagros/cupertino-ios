# App Alumnos

> Aplicación móvil para la gestión de alumnos universitarios, construida con **Flutter** y diseño **Cupertino (iOS-style)**.

---

## Funcionalidades

- **Login** — Autenticación con usuario y contraseña (`admin` / `1234`), validación de campos y mensaje de error.
- **Dashboard** — Panel principal con estadísticas totales y conteo de alumnos por carrera, acceso a todas las secciones y cierre de sesión.
- **Registrar Alumno** — Formulario con 7 campos (nombre, correo, teléfono, edad, dirección, carrera, ciclo) y validaciones completas.
- **Listar Alumnos** — Lista scrolleable con buscador en tiempo real por nombre. Muestra carrera y ciclo de cada alumno.
- **Detalle Alumno** — Vista completa con opción para eliminar al alumno mediante diálogo de confirmación.
- **Preguntas Frecuentes** — Sección FAQ con acordeón expandible/colapsable.

---

## Tecnologias

| | |
|---|---|
| Framework | Flutter 3.x |
| Lenguaje | Dart 3.x |
| UI | Cupertino (iOS native style) |
| Estado | `setState` (sin gestor externo) |
| Almacenamiento | En memoria (lista estática) |
| Plataformas | Android, iOS, Web, Windows, macOS, Linux |

---

## Paleta de colores

```
#131A36  —  Azul oscuro / Navy       → NavBar, botones principales
#3B366E  —  Morado oscuro            → Tarjetas de estadísticas
#765CB2  —  Morado medio             → Iconos, acentos
#CD89FA  —  Lila claro               → Chevrons, detalles
#FFC6F4  —  Rosa pastel              → Fondo general
```

---

## Estructura del proyecto

```
lib/
├── main.dart                        # Punto de entrada, configuración del tema
├── models/
│   └── alumno.dart                  # Modelo de datos del alumno
├── data/
│   └── alumnos_data.dart            # Repositorio en memoria + CRUD + estadísticas
└── screens/
    ├── login_screen.dart            # Pantalla de inicio de sesión
    ├── dashboard_screen.dart        # Panel principal con grid de opciones
    ├── registrar_alumno_screen.dart # Formulario de registro
    ├── listar_alumno_screen.dart    # Lista con buscador
    ├── detalle_alumno_screen.dart   # Vista detalle + eliminar
    ├── perfil_screen.dart           # Perfil del usuario
    └── faq_screen.dart              # Preguntas frecuentes (acordeón)
```

---

## Instalación y ejecución

### Requisitos previos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) `^3.12.0`
- Dart `^3.0.0`
- Android Studio / VS Code con extensiones de Flutter

### Pasos

```bash
# 1. Clona el repositorio
git clone <url-del-repositorio>
cd flutter_application_1

# 2. Instala dependencias
flutter pub get

# 3. Ejecuta la app
flutter run
```

### Ejecutar en plataforma específica

```bash
flutter run -d android     # Android
flutter run -d ios         # iOS (requiere macOS)
flutter run -d chrome      # Web
flutter run -d windows     # Windows
```

---

## Credenciales de acceso

```
Usuario:    admin
Contraseña: 1234
```

---

## Modelo de datos

Cada alumno almacena los siguientes campos:

| Campo | Tipo | Descripción |
|-------|------|-------------|
| `nombre` | `String` | Nombre completo |
| `correo` | `String` | Correo electrónico |
| `telefono` | `String` | Número de teléfono |
| `edad` | `int` | Edad del alumno |
| `direccion` | `String` | Dirección domiciliaria |
| `carrera` | `String` | Carrera universitaria |
| `ciclo` | `String` | Ciclo académico actual |

---

## Datos precargados

La app inicia con 4 alumnos de ejemplo:

| Nombre | Carrera | Ciclo |
|--------|---------|-------|
| Carlos Mendoza | Ingeniería de Redes | III |
| Valeria Quispe | Diseño Gráfico Digital | V |
| Rodrigo Salinas | Ingeniería Electrónica | II |
| Gabriela Torres | Administración de Empresas | VII |

---

## Dependencias

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

---

*Desarrollado con Flutter — UI Cupertino*
