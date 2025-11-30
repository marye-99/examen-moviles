# Configuración del Backend

## 📍 Encontrar la URL de tu Backend Spring Boot

### 1. Verificar el puerto del backend

Abre tu proyecto Spring Boot y busca el archivo `application.properties` o `application.yml` en la carpeta `src/main/resources/`.

**En application.properties:**
```properties
server.port=8080
```

**En application.yml:**
```yaml
server:
  port: 8080
```

Si no encuentras esta configuración, el puerto por defecto es **8080**.

### 2. Configurar la URL en Flutter

Edita el archivo `lib/data/config/api_config.dart`:

#### Para Emulador Android:
```dart
static const String baseUrl = 'http://10.0.2.2:8080';
```
> **Nota:** `10.0.2.2` es la IP especial que el emulador Android usa para acceder a `localhost` de tu computadora.

#### Para Dispositivo Físico:
1. Encuentra tu IP local:
   - **Windows:** Abre CMD y ejecuta `ipconfig`, busca "Dirección IPv4"
   - **Mac/Linux:** Abre Terminal y ejecuta `ifconfig` o `ip addr`
   
2. Usa esa IP en la configuración:
```dart
static const String baseUrl = 'http://192.168.1.X:8080';  // Reemplaza X con tu IP
```

#### Para iOS Simulator:
```dart
static const String baseUrl = 'http://localhost:8080';
```

## 🚀 Pasos para Ejecutar

### 1. Iniciar el Backend Spring Boot

En tu proyecto Spring Boot, ejecuta:

```bash
# Con Maven
./mvnw spring-boot:run

# Con Gradle
./gradlew bootRun

# O desde tu IDE (IntelliJ IDEA, Eclipse, VS Code)
# Click derecho en la clase principal -> Run
```

Verifica que el backend esté corriendo visitando:
```
http://localhost:8080/api/pedidos
```

### 2. Configurar Flutter

```bash
# Instalar dependencias
flutter pub get

# Verificar dispositivos disponibles
flutter devices

# Ejecutar la app
flutter run
```

## 🔍 Verificar Conexión

### Probar endpoints manualmente:

**Listar pedidos:**
```bash
curl http://localhost:8080/api/pedidos
```

**Listar clientes:**
```bash
curl http://localhost:8080/api/clientes
```

**Listar platos:**
```bash
curl http://localhost:8080/api/platos
```

## ⚠️ Problemas Comunes

### Error: "Connection refused" o "Failed to connect"

**Solución 1:** Verifica que el backend esté corriendo
```bash
# Debería mostrar el proceso de Java
netstat -ano | findstr :8080
```

**Solución 2:** Verifica la URL en `api_config.dart`
- Para emulador Android: `http://10.0.2.2:8080`
- Para dispositivo físico: `http://TU_IP_LOCAL:8080`

**Solución 3:** Desactiva el firewall temporalmente o permite el puerto 8080

### Error: "CORS policy"

Si usas Flutter Web, necesitas configurar CORS en tu backend Spring Boot:

```java
@Configuration
public class WebConfig implements WebMvcConfigurer {
    @Override
    public void addCorsMappings(CorsRegistry registry) {
        registry.addMapping("/api/**")
                .allowedOrigins("*")
                .allowedMethods("GET", "POST", "PUT", "DELETE")
                .allowedHeaders("*");
    }
}
```

### Error: "No route to host" (Dispositivo físico)

1. Asegúrate de que tu computadora y dispositivo estén en la misma red WiFi
2. Verifica que el firewall no esté bloqueando conexiones entrantes
3. Usa tu IP local (no 127.0.0.1 ni localhost)

## 📱 Configuración por Plataforma

### Android (Emulador)
```dart
static const String baseUrl = 'http://10.0.2.2:8080';
```

### Android (Dispositivo Físico)
```dart
static const String baseUrl = 'http://192.168.1.X:8080';  // Tu IP local
```

### iOS (Simulator)
```dart
static const String baseUrl = 'http://localhost:8080';
```

### iOS (Dispositivo Físico)
```dart
static const String baseUrl = 'http://192.168.1.X:8080';  // Tu IP local
```

## 🧪 Probar la Conexión

1. Inicia el backend Spring Boot
2. Abre la app Flutter
3. Intenta crear un cliente o plato primero
4. Luego crea un pedido usando esos datos
5. Verifica que los datos aparezcan en la lista

## 📊 Estructura de Datos Esperada

Tu backend debe retornar JSON en este formato:

**Pedido:**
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
    "descripcion": "Ceviche de pescado",
    "precio": 25.50
  }
}
```

**Cliente:**
```json
{
  "id": 1,
  "nombre": "Juan Pérez",
  "telefono": "987654321"
}
```

**Plato:**
```json
{
  "id": 1,
  "nombre": "Ceviche",
  "descripcion": "Ceviche de pescado",
  "precio": 25.50
}
```

## 💡 Tips

1. **Siempre inicia el backend antes de la app móvil**
2. **Usa Postman o curl para probar los endpoints primero**
3. **Revisa los logs del backend para ver las peticiones**
4. **Usa el inspector de red de Flutter DevTools para debug**

## 🆘 Ayuda Adicional

Si sigues teniendo problemas:

1. Verifica los logs del backend
2. Usa `flutter run -v` para ver logs detallados
3. Revisa la consola de Flutter DevTools
4. Asegúrate de que las entidades del backend coincidan con las de Flutter
