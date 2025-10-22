# Reportes en el Mapa - Flutter App

Una aplicación Flutter que permite crear y visualizar reportes geolocalizados usando OpenStreetMap y Supabase como backend.

## Características

- 🗺️ **Mapa interactivo** con OpenStreetMap
- 📍 **Geolocalización** automática del usuario
- 📝 **Creación de reportes** con long press en el mapa
- 📸 **Subida de imágenes** desde cámara o galería
- 🏷️ **Categorización** de reportes (bache, carretera, retén, accidente, basura, otro)
- 🔍 **Visualización de reportes cercanos** al usuario
- 📱 **Interfaz responsive** y moderna

## Tecnologías Utilizadas

- **Flutter** - Framework de desarrollo
- **OpenStreetMap** - Servicio de mapas
- **Supabase** - Backend y base de datos
- **GetX** - Gestión de estado
- **Geolocator** - Ubicación del usuario
- **Image Picker** - Selección de imágenes

## Configuración

### 1. Instalar dependencias

```bash
flutter pub get
```

### 2. Configurar Supabase

1. Sigue las instrucciones en [SUPABASE_SETUP.md](SUPABASE_SETUP.md)
2. Configura las variables de entorno en el archivo `.env`

### 3. Ejecutar la aplicación

```bash
flutter run
```

## Estructura del Proyecto

```
lib/
├── core/
│   ├── config/
│   │   └── supabase_config.dart
│   └── constants/
│       └── app_colors.dart
├── data/
│   ├── models/
│   │   └── report_model.dart
│   └── services/
│       ├── report_service.dart
│       └── storage_service.dart
├── presentation/
│   ├── controllers/
│   │   └── map_controller.dart
│   └── pages/
│       ├── map_page.dart
│       └── report_form_page.dart
└── main.dart
```

## Funcionalidades

### Mapa Principal
- Muestra la ubicación actual del usuario
- Carga automáticamente reportes cercanos
- Permite crear nuevos reportes con long press
- Visualiza reportes con marcadores coloridos por categoría

### Formulario de Reporte
- Campos obligatorios: nombre, descripción, categoría
- Selección de hasta 5 imágenes
- Validación de formulario
- Subida automática a Supabase Storage

### Categorías de Reportes
- 🕳️ **Bache** - Problemas en la vía
- 🛣️ **Carretera** - Estado de carreteras
- 🚧 **Retén** - Controles de tránsito
- 🚨 **Accidente** - Incidentes viales
- 🗑️ **Basura** - Problemas de limpieza
- 📍 **Otro** - Otras situaciones

## Permisos Requeridos

- **Ubicación** - Para centrar el mapa y cargar reportes cercanos
- **Cámara** - Para tomar fotos de reportes
- **Almacenamiento** - Para acceder a la galería de fotos

## Base de Datos

La aplicación utiliza una tabla `reports` en Supabase con la siguiente estructura:

```sql
CREATE TABLE reports (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  category TEXT NOT NULL,
  latitude DOUBLE PRECISION NOT NULL,
  longitude DOUBLE PRECISION NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  image_urls TEXT[] DEFAULT '{}'
);
```

## Almacenamiento

Las imágenes se almacenan en un bucket público de Supabase llamado `report-photos` con las siguientes políticas:

- Lectura pública
- Subida pública
- Actualización pública
- Eliminación pública

## Contribuir

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo [LICENSE](LICENSE) para detalles.