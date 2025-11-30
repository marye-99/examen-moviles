# Sistema de Gestión de Pedidos - Flutter

Aplicación móvil desarrollada en Flutter que consume servicios REST de un backend Spring Boot para gestionar pedidos de restaurante.

## 📋 Características

- **Arquitectura Clean Architecture** (Domain / Data / Presentation)
- **Material Design 3** con soporte de tema claro/oscuro
- **CRUD completo** de Pedidos
- Gestión de Clientes y Platos
- Navegación fluida entre pantallas
- Manejo de errores robusto
- Consumo de API REST mediante HTTP

## 🏗️ Arquitectura del Proyecto

```
lib/
├── domain/
│   └── entities/          # Entidades del dominio
│       ├── pedido.dart
│       ├── cliente.dart
│       └── plato.dart
├── data/
│   ├── config/           # Configuración de API
│   │   └── api_config.dart
│   └── repositories/     # Repositorios para acceso a datos
│       ├── pedido_repository.dart
│       ├── cliente_repository.dart
│       └── plato_repository.dart
└── presentation/
    ├── providers/        # Gestión de estado con Provider
    │   ├── pedido_provider.dart
    │   ├── cliente_provider.dart
    │   ├── plato_provider.dart
    │   └── theme_provider.dart
    ├── screens/          # Pantallas de la aplicación
    │   ├── pedido_list_screen.dart
    │   ├── pedido_form_screen.dart
    │   ├── cliente_list_screen.dart
    │   └── plato_list_screen.dart
    ├── widgets/          # Widgets reutilizables
    └── theme/            # Configuración de temas
        └── app_theme.dart
```

## 🚀 Configuración

### 1. Configurar la URL del Backend

Edita el archivo `lib/data/config/api_config.dart`:

```dart
class ApiConfig {
  // Para emulador Android:
  static const String baseUrl = 'http://10.0.2.2:8080';
  
  // Para dispositivo físico (reemplaza con tu IP local):
  // static const String baseUrl = 'http://192.168.1.X:8080';
  
  // Para iOS o web:
  // static const String baseUrl = 'http://localhost:8080';
  
  static const String apiPath = '/api';
  
  static String get pedidosUrl => '$baseUrl$apiPath/pedidos';
  static String get clientesUrl => '$baseUrl$apiPath/clientes';
  static String get platosUrl => '$baseUrl$apiPath/platos';
}
```

### 2. Instalar Dependencias

```bash
flutter pub get
```

### 3. Ejecutar la Aplicación

```bash
flutter run
```

## 📱 Funcionalidades

### Gestión de Pedidos
- ✅ Listar todos los pedidos
- ✅ Crear nuevo pedido
- ✅ Editar pedido existente
- ✅ Eliminar pedido
- ✅ Ver detalles completos del pedido

### Gestión de Clientes
- ✅ Listar clientes
- ✅ Agregar nuevo cliente

### Gestión de Platos
- ✅ Listar platos con precios
- ✅ Agregar nuevo plato

## 🎨 Características de UI/UX

- **Material Design 3** con esquema de colores dinámico
- **Tema claro/oscuro** configurable
- **Navegación intuitiva** con drawer lateral
- **Feedback visual** con SnackBars
- **Estados de carga** con indicadores
- **Manejo de errores** con mensajes claros
- **Pull to refresh** en listas
- **Diálogos de confirmación** para acciones destructivas

## 🔧 Dependencias Principales

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.2.0              # Cliente HTTP
  provider: ^6.1.1          # Gestión de estado
  shared_preferences: ^2.2.2 # Persistencia local
  intl: ^0.19.0             # Formateo de fechas
```

## 📡 Endpoints del Backend

La aplicación consume los siguientes endpoints:

- `GET /api/pedidos` - Listar pedidos
- `POST /api/pedidos` - Crear pedido
- `PUT /api/pedidos/{id}` - Actualizar pedido
- `DELETE /api/pedidos/{id}` - Eliminar pedido
- `GET /api/clientes` - Listar clientes
- `POST /api/clientes` - Crear cliente
- `GET /api/platos` - Listar platos
- `POST /api/platos` - Crear plato

## 🔍 Estructura de Datos

### Pedido
```json
{
  "id": 1,
  "numeroMesa": 5,
  "cliente": {
    "id": 1,
    "nombre": "Juan Pérez",
    "telefono": "987654321"
  },
  "plato": {
    "id": 1,
    "nombre": "Ceviche",
    "descripcion": "Ceviche de pescado fresco",
    "precio": 25.50
  }
}
```

## 🐛 Solución de Problemas

### Error de conexión al backend

1. Verifica que el backend esté ejecutándose
2. Confirma la URL correcta en `api_config.dart`
3. Para emulador Android, usa `10.0.2.2` en lugar de `localhost`
4. Para dispositivo físico, usa tu IP local y asegúrate de estar en la misma red

### Problemas con dependencias

```bash
flutter clean
flutter pub get
```

## 📝 Notas del Examen

Este proyecto cumple con los siguientes requisitos:

✅ **Clean Architecture** implementada (domain/data/presentation)
✅ **Material Design 3** con colorScheme
✅ **CRUD completo** de Pedidos
✅ **Navegación** entre pantallas
✅ **Manejo de errores** robusto
✅ **Consumo de API REST** con http

## 👨‍💻 Desarrollo

Para agregar nuevas funcionalidades:

1. **Entidades**: Agregar en `lib/domain/entities/`
2. **Repositorios**: Agregar en `lib/data/repositories/`
3. **Providers**: Agregar en `lib/presentation/providers/`
4. **Pantallas**: Agregar en `lib/presentation/screens/`

## 📄 Licencia

Proyecto académico - Examen de Desarrollo Móvil
