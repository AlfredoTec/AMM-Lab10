# 🎬 Prime Video — Flutter App

Réplica del diseño de la landing page de **Amazon Prime Video** desarrollada en Flutter. Proyecto educativo que implementa los conceptos fundamentales del framework en una interfaz oscura, moderna y completamente funcional.

---

## 📱 Pantallas

### 🏠 WelcomeScreen
Landing page de bienvenida. Hero banner con imagen local, llamada a la acción, grilla de beneficios con Cards, vista previa del catálogo y sección de preguntas frecuentes con `ExpansionTile`.

### 🎥 HomeScreen
Catálogo principal. Carrusel de contenido destacado con `PageView`, pestañas de navegación horizontal y secciones de categorías con scroll horizontal. Incluye `BottomNavigationBar`.

### 🎞️ DetailScreen
Detalle de cada título. `SliverAppBar` colapsable, botones de acción, metadatos con `ListTile` (rating, año, duración, género), chips de etiquetas y sección de títulos relacionados.

### 🗂️ CategoriesScreen
Exploración por género. Panel lateral con `ListView` + `ListTile` para filtrar, y `GridView` de resultados que se actualiza en tiempo real.

---

## 🧩 Conceptos Implementados

| Concepto | Descripción |
|---|---|
| `ListView` | Horizontal en categorías, vertical en géneros, `CustomScrollView` en bienvenida |
| `ListTile` | Sidebar de géneros y metadatos en pantalla de detalle |
| Listas y Mapas | Datos como `List<Map<String,dynamic>>`, categorías como `Map<String,List<String>>` |
| Rutas | Rutas nombradas con `onGenerateRoute` y animación `SlideTransition` |
| Tema Global | `ThemeData` oscuro centralizado con colores, tipografía y estilos de widgets |
| `Card` | Pósters de películas, carrusel destacado y cards de beneficios |
| Imágenes locales | `Image.asset` desde `assets/images/` |
| Imágenes en la nube | `CachedNetworkImage` con caché automático y placeholder |

---

## 🔤 Tipografía — 3 Familias

```
Montserrat  →  Títulos, encabezados, logotipo de la app
Lato        →  Cuerpo de texto, descripciones, botones
Oswald      →  Badges, ratings, géneros, metadatos
```

Gestionadas con el paquete `google_fonts`, integradas en el `TextTheme` global para que todos los widgets las hereden automáticamente.

---

## 🗂️ Estructura del Proyecto

```
lib/
├── main.dart                  # Punto de entrada, MaterialApp
├── theme/
│   └── app_theme.dart         # Tema global, colores y fuentes
├── models/
│   └── movie.dart             # Clase Movie con fromMap() / toMap()
├── data/
│   └── content_data.dart      # Catálogo como List<Map> y categorías como Map
├── routes/
│   └── app_routes.dart        # Rutas nombradas y SlideTransition
├── screens/
│   ├── welcome_screen.dart    # Landing page
│   ├── home_screen.dart       # Catálogo principal
│   ├── detail_screen.dart     # Detalle de título
│   └── categories_screen.dart # Exploración por género
└── widgets/
    ├── movie_card.dart        # Tarjeta de póster y tarjeta destacada
    ├── category_section.dart  # Fila de categoría con título y lista
    ├── hero_banner.dart       # Carrusel PageView con indicadores
    └── custom_app_bar.dart    # AppBar con logo y TabBar de categorías
```

---

## 🎨 Paleta de Colores

```
#0F171E  →  Fondo principal
#1A242F  →  Superficies y cards
#00A8E1  →  Azul Prime (acento primario)
#FF9900  →  Naranja Amazon (acento secundario)
#FFD700  →  Dorado para ratings
```

---

## 🧭 Flujo de Navegación

```
WelcomeScreen
    └──► HomeScreen
              ├──► DetailScreen ◄──┐
              │        └───────────┘ (títulos relacionados)
              └──► CategoriesScreen
                        └──► DetailScreen
```

Todas las transiciones usan `SlideTransition` definida de forma centralizada en `AppRoutes`.

---

## 📦 Dependencias

```yaml
google_fonts: ^6.2.1          # Montserrat, Lato y Oswald
cached_network_image: ^3.3.1  # Carga y caché de imágenes de red
```

---

## 🚀 Cómo Ejecutar

```bash
# Instalar dependencias
flutter pub get

# Ejecutar en Chrome
flutter run -d chrome

# Ejecutar en web-server (puerto personalizado)
flutter run -d web-server --web-port 8080

# Construir para web
flutter build web
```

---

## 🖼️ Imágenes

Las imágenes **locales** se encuentran en `assets/images/` y se cargan con `Image.asset()`. Las imágenes **en la nube** se obtienen con `CachedNetworkImage`, que gestiona automáticamente la descarga, el caché, el placeholder de carga y el widget de error.

---

*Proyecto desarrollado con Flutter 3.x como ejercicio de los conceptos fundamentales del framework.*
