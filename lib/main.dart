import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/repositories/pedido_repository.dart';
import 'data/repositories/cliente_repository.dart';
import 'data/repositories/plato_repository.dart';
import 'domain/usecases/get_all_pedidos_usecase.dart';
import 'domain/usecases/create_pedido_usecase.dart';
import 'domain/usecases/update_pedido_usecase.dart';
import 'domain/usecases/delete_pedido_usecase.dart';
import 'domain/usecases/get_all_clientes_usecase.dart';
import 'domain/usecases/create_cliente_usecase.dart';
import 'domain/usecases/get_all_platos_usecase.dart';
import 'domain/usecases/create_plato_usecase.dart';
import 'presentation/providers/pedido_provider.dart';
import 'presentation/providers/cliente_provider.dart';
import 'presentation/providers/plato_provider.dart';
import 'presentation/providers/theme_provider.dart';
import 'presentation/screens/pedido_list_screen.dart';
import 'presentation/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Inicializar repositorios
    final pedidoRepository = PedidoRepositoryImpl();
    final clienteRepository = ClienteRepositoryImpl();
    final platoRepository = PlatoRepositoryImpl();

    // Inicializar use cases para Pedidos
    final getAllPedidosUseCase = GetAllPedidosUseCase(pedidoRepository);
    final createPedidoUseCase = CreatePedidoUseCase(pedidoRepository);
    final updatePedidoUseCase = UpdatePedidoUseCase(pedidoRepository);
    final deletePedidoUseCase = DeletePedidoUseCase(pedidoRepository);

    // Inicializar use cases para Clientes
    final getAllClientesUseCase = GetAllClientesUseCase(clienteRepository);
    final createClienteUseCase = CreateClienteUseCase(clienteRepository);

    // Inicializar use cases para Platos
    final getAllPlatosUseCase = GetAllPlatosUseCase(platoRepository);
    final createPlatoUseCase = CreatePlatoUseCase(platoRepository);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PedidoProvider(
            getAllPedidosUseCase,
            createPedidoUseCase,
            updatePedidoUseCase,
            deletePedidoUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ClienteProvider(
            getAllClientesUseCase,
            createClienteUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => PlatoProvider(
            getAllPlatosUseCase,
            createPlatoUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Gestión de Pedidos',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            home: const PedidoListScreen(),
          );
        },
      ),
    );
  }
}

