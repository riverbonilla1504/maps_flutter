# Configuración de Supabase

## 1. Crear proyecto en Supabase

1. Ve a [supabase.com](https://supabase.com)
2. Crea una cuenta o inicia sesión
3. Crea un nuevo proyecto
4. Anota la URL y la clave anónima (anon key)

## 2. Configurar variables de entorno

Edita el archivo `.env` en la raíz del proyecto y agrega tus credenciales:

```env
SUPABASE_URL=tu_url_de_supabase_aqui
SUPABASE_ANON_KEY=tu_clave_anonima_aqui
```

## 3. Crear tabla de reportes

Ejecuta este SQL en el editor SQL de Supabase:

```sql
-- Crear tabla de reportes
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

-- Crear índices para mejorar el rendimiento
CREATE INDEX idx_reports_location ON reports USING GIST (point(longitude, latitude));
CREATE INDEX idx_reports_created_at ON reports (created_at DESC);
CREATE INDEX idx_reports_category ON reports (category);

-- Habilitar RLS (Row Level Security)
ALTER TABLE reports ENABLE ROW LEVEL SECURITY;

-- Crear política para permitir lectura pública
CREATE POLICY "Allow public read access" ON reports
  FOR SELECT USING (true);

-- Crear política para permitir inserción pública
CREATE POLICY "Allow public insert" ON reports
  FOR INSERT WITH CHECK (true);
```

## 4. Configurar Storage

1. Ve a Storage en el panel de Supabase
2. Crea un bucket llamado `report-photos`
3. Configura el bucket como público:
   - Ve a la configuración del bucket
   - Marca "Public bucket" como verdadero

## 5. Configurar políticas de Storage

Ejecuta este SQL para permitir acceso público al storage:

```sql
-- Crear política para permitir acceso público de lectura
CREATE POLICY "Public read access" ON storage.objects
  FOR SELECT USING (bucket_id = 'report-photos');

-- Crear política para permitir subida de archivos
CREATE POLICY "Public upload access" ON storage.objects
  FOR INSERT WITH CHECK (bucket_id = 'report-photos');

-- Crear política para permitir actualización de archivos
CREATE POLICY "Public update access" ON storage.objects
  FOR UPDATE USING (bucket_id = 'report-photos');

-- Crear política para permitir eliminación de archivos
CREATE POLICY "Public delete access" ON storage.objects
  FOR DELETE USING (bucket_id = 'report-photos');
```

## 6. Verificar configuración

Una vez configurado todo:

1. Ejecuta `flutter pub get` para instalar dependencias
2. Ejecuta `flutter run` para probar la aplicación
3. Verifica que puedas crear reportes y subir imágenes

## Notas importantes

- Asegúrate de que el archivo `.env` esté en la raíz del proyecto
- No subas el archivo `.env` a control de versiones
- Las políticas de RLS permiten acceso público, ajusta según tus necesidades de seguridad
