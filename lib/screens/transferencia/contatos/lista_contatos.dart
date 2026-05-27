import 'package:flutter/material.dart';

import '../../../database/app_database.dart';
import '../../../models/contato.dart';
import '../formulario.dart';
import 'formulario_contato.dart';

class ListaContatos extends StatefulWidget {
  const ListaContatos({super.key});

  @override
  State<ListaContatos> createState() => _ListaContatosState();
}

class _ListaContatosState extends State<ListaContatos> {
  static const _tituloAppBar = 'Contatos';
  late Future<List<Contato>> _futureContatos;

  @override
  void initState() {
    super.initState();
    _recarregarLista();
  }

  void _recarregarLista() {
    setState(() {
      _futureContatos = buscarContatos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(_tituloAppBar),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _recarregarLista,
          ),
        ],
      ),
      body: FutureBuilder<List<Contato>>(
        future: _futureContatos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Erro ao carregar contatos: ${snapshot.error}'),
            );
          }

          final contatos = snapshot.data ?? [];

          if (contatos.isEmpty) {
            return const Center(child: Text('Nenhum contato encontrado.'));
          }

          return ListView.builder(
            itemCount: contatos.length,
            itemBuilder: (context, index) {
              final contato = contatos[index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(contato.nome),
                  subtitle: Text('Conta: ${contato.numeroConta}'),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => FormularioTransferencia(
                          numeroConta: contato.numeroConta,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const FormularioContato(),
            ),
          );
          _recarregarLista();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
