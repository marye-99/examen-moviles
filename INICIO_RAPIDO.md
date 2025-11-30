# 🚀 Inicio Rápido

## Pasos para ejecutar el proyecto

### 1. Configurar Backend
```dart
// Edita: lib/data/config/api_config.dart
static const String baseUrl = 'http://10.0.2.2:8080'; // Para emulador Android
```

### 2. Instalar dependencias
```bash
flutter pub get
```

### 3. Iniciar Backend Spring Boot
```bash
./mvnw spring-boot:run
```

### 4. Ejecutar Flutter
```bash
flutter run
```

## ✅ Checklist

- [ ] Backend corriendo en puerto 8080
- [ ] URL configurada en `api_config.dart`
- [ ] Dependencias instaladas (`flutter pub get`)
- [ ] Dispositivo/emulador conectado (`flutter devices`)

## 🎯 Orden de prueba

1. Crear clientes (menú lateral → Clientes)
2. Crear platos (menú lateral → Platos)
3. Crear pedidos (pantalla principal)
4. Probar editar y eliminar

## 📱 URLs por plataforma

- **Emulador Android:** `http://10.0.2.2:8080`
- **Dispositivo físico:** `http://TU_IP:8080`
- **iOS Simulator:** `http://localhost:8080`

## 🆘 Problemas comunes

**Error de conexión:**
- Verifica que el backend esté corriendo
- Revisa la URL en `api_config.dart`

**No aparecen datos:**
- Crea clientes y platos primero
- Verifica los endpoints en Postman

Ver `CONFIGURACION_BACKEND.md` para más detalles.
