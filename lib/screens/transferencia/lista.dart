import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../database/app_database.dart';
import '../../models/transferencia.dart';
import 'formulario.dart';

class ListaTransferencias extends StatefulWidget {
  const ListaTransferencias({super.key});

  @override
  State<ListaTransferencias> createState() => _ListaTransferenciasState();
}

class _ListaTransferenciasState extends State<ListaTransferencias> {
  late Future<List<Transferencia>> _futureTransferencias;

  @override
  void initState() {
    super.initState();
    _recarregarLista();
  }

  void _recarregarLista() {
    setState(() {
      _futureTransferencias = buscarTransferencias();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transferências'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _recarregarLista,
          ),
        ],
      ),
      body: FutureBuilder<List<Transferencia>>(
        future: _futureTransferencias,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Erro ao carregar transferências: ${snapshot.error}'),
            );
          }

          final transferencias = snapshot.data ?? [];

          if (transferencias.isEmpty) {
            return const Center(child: Text('Nenhuma transferência encontrada.'));
          }

          final formatador = NumberFormat.simpleCurrency(locale: 'pt_BR');

          return ListView.builder(
            itemCount: transferencias.length,
            itemBuilder: (context, index) {
              final transferencia = transferencias[index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: const Icon(
                    Icons.monetization_on,
                    color: Colors.green,
                  ),
                  title: Text(formatador.format(transferencia.valor)),
                  subtitle: Text('Conta: ${transferencia.numeroConta}'),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const FormularioTransferencia(),
            ),
          );
          _recarregarLista();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
