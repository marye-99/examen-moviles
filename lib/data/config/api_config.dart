class ApiConfig {
  // Cambia esta URL según tu configuración
  // Para emulador Android: http://10.0.2.2:PUERTO
  // Para dispositivo físico: http://tu-ip-local:PUERTO
  // Para iOS simulator: http://localhost:PUERTO
  
  // IMPORTANTE: 3306 es el puerto de MySQL, NO de Spring Boot
  // Busca el puerto correcto en application.properties (usualmente 8080)
  static const String baseUrl = 'http://10.0.2.2:8080';
  static const String apiPath = '/api';
  
  static String get pedidosUrl => '$baseUrl$apiPath/pedidos';
  static String get clientesUrl => '$baseUrl$apiPath/clientes';
  static String get platosUrl => '$baseUrl$apiPath/platos';
}
