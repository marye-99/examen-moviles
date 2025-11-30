import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/pedido.dart';
import '../providers/pedido_provider.dart';
import '../providers/cliente_provider.dart';
import '../providers/plato_provider.dart';

class PedidoFormScreen extends StatefulWidget {
  final Pedido? pedido;

  const PedidoFormScreen({super.key, this.pedido});

  @override
  State<PedidoFormScreen> createState() => _PedidoFormScreenState();
}

class _PedidoFormScreenState extends State<PedidoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _numeroMesaController = TextEditingController();

  int? _selectedClienteId;
  int? _selectedPlatoId;

  @override
  void initState() {
    super.initState();
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ClienteProvider>().loadClientes();
      context.read<PlatoProvider>().loadPlatos();
    });

    if (widget.pedido != null) {
      _numeroMesaController.text = widget.pedido!.numeroMesa.toString();
      _selectedClienteId = widget.pedido!.cliente.id;
      _selectedPlatoId = widget.pedido!.plato.id;
    }
  }

  @override
  void dispose() {
    _numeroMesaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.pedido != null;
    final clienteProvider = context.watch<ClienteProvider>();
    final platoProvider = context.watch<PlatoProvider>();

    if (clienteProvider.isLoading || platoProvider.isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text(isEditing ? 'Editar Pedido' : 'Nuevo Pedido'),
          elevation: 0,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Pedido' : 'Nuevo Pedido'),
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Información del Pedido',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _numeroMesaController,
                      decoration: const InputDecoration(
                        labelText: 'Número de Mesa',
                        prefixIcon: Icon(Icons.table_restaurant),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor ingrese el número de mesa';
                        }
                        if (int.tryParse(value) == null) {
                          return 'Ingrese un número válido';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Seleccionar Cliente',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int>(
                      decoration: const InputDecoration(
                        labelText: 'Cliente',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                      items: clienteProvider.clientes.map((cliente) {
                        return DropdownMenuItem<int>(
                          value: cliente.id,
                          child: Text('${cliente.nombre} - ${cliente.telefono}'),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedClienteId = value;
                        });
                      },
                      validator: (value) {
                        if (value == null) {
                          return 'Por favor seleccione un cliente';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Seleccionar Plato',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int>(
                      decoration: const InputDecoration(
                        labelText: 'Plato',
                        prefixIcon: Icon(Icons.restaurant),
                        border: OutlineInputBorder(),
                      ),
                      items: platoProvider.platos.map((plato) {
                        return DropdownMenuItem<int>(
                          value: plato.id,
                          child: Text('${plato.nombre} - S/ ${plato.precio.toStringAsFixed(2)}'),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedPlatoId = value;
                        });
                      },
                      validator: (value) {
                        if (value == null) {
                          return 'Por favor seleccione un plato';
                        }
                        return null;
                      },
                    ),
                    if (_selectedPlatoId != null) ...[
                      const SizedBox(height: 12),
                      Builder(
                        builder: (context) {
                          final plato = platoProvider.platos.firstWhere(
                            (p) => p.id == _selectedPlatoId,
                          );
                          return Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  plato.nombre,
                                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  plato.descripcion,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Precio: S/ ${plato.precio.toStringAsFixed(2)}',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _submitForm,
              icon: const Icon(Icons.save),
              label: Text(isEditing ? 'Actualizar Pedido' : 'Crear Pedido'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final clienteProvider = context.read<ClienteProvider>();
    final platoProvider = context.read<PlatoProvider>();
    final pedidoProvider = context.read<PedidoProvider>();

    final cliente = clienteProvider.clientes.firstWhere(
      (c) => c.id == _selectedClienteId,
    );
    final plato = platoProvider.platos.firstWhere(
      (p) => p.id == _selectedPlatoId,
    );

    final pedido = Pedido(
      id: widget.pedido?.id,
      numeroMesa: int.parse(_numeroMesaController.text),
      cliente: cliente,
      plato: plato,
    );

    bool success;
    if (widget.pedido != null) {
      success = await pedidoProvider.updatePedido(widget.pedido!.id!, pedido);
    } else {
      success = await pedidoProvider.createPedido(pedido);
    }

    if (mounted) {
      if (success) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 12),
                Text(widget.pedido != null
                    ? '✓ Pedido actualizado exitosamente'
                    : '✓ Pedido creado exitosamente'),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('Error: ${pedidoProvider.error}'),
                ),
              ],
            ),
            backgroundColor: Theme.of(context).colorScheme.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}
