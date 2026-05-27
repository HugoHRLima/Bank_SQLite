import 'package:flutter/material.dart';
import 'transferencia/contatos/lista_contatos.dart';
import 'transferencia/lista.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),

      // Envolve o corpo com SingleChildScrollView para evitar overflow e permitir rolagem
      body: SingleChildScrollView(
        child: Container(
          // fundo suave e padding
          color: Colors.grey.shade300,
          padding: const EdgeInsets.all(16),

          child: Padding(
            padding: const EdgeInsets.all(8.0),

            child: Column(
              //redefinição dos alinhamentos
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,

              children: <Widget>[
                // logotipo com bordas arredondadas
                ClipRRect(
                  //
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset("images/bytebank_logo.png", height: 200),
                ),

                // Espaçamento entre o logotipo e a linha de opções
                const SizedBox(height: 32.0),//

                // Cria uma linha com dois "cards" lado a lado (Contatos e Transferências)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                  children: [
                    // Primeiro card: Contatos
                    _FeatureItem(
                      nome: 'Contatos',
                      icone: Icons.people,
                      onClick: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const ListaContatos(),
                          ),
                        );
                      },
                    ),

                    // Segundo card: Transferências
                    _FeatureItem(
                      nome: 'Transferências',
                      icone: Icons.monetization_on,
                      onClick: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const ListaTransferencias(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final String nome;
  final IconData icone;
  final void Function() onClick;

  const _FeatureItem({
    required this.nome,
    required this.icone,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.primary,
      borderRadius: BorderRadius.circular(12),
      elevation: 2, //sombra leve

      // Usa InkWell para efeito visual de toque
      child: InkWell(
        onTap: onClick,
        borderRadius: BorderRadius.circular(12),

        child: Container(
          height: 120,
          width: 120,
          padding: const EdgeInsets.all(8),

          // Coluna centralizada com ícone e texto
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icone, color: Colors.white, size: 32),

              const SizedBox(height: 8),

              // Ajuste principal: uso de FittedBox para adaptar o texto ao espaço disponível
              FittedBox(
                fit: BoxFit.scaleDown, //reduz o texto apenas quando necessário
                child: Text(
                  nome,
                  textAlign:
                      TextAlign.center, // centraliza o texto em caso de quebra
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize:
                        16, // tamanho base, mas será reduzido automaticamente se necessário
                    //deixa o texto mais legível em telas pequenas.
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
