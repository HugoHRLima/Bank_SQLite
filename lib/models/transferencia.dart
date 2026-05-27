class Transferencia {
  final int? id;
  final double valor;
  final int numeroConta;

  Transferencia({
    required this.valor,
    required this.numeroConta,
    this.id,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'valor': valor,
      'numero_conta': numeroConta,
    };
  }

  @override
  String toString() {
    return 'Transferencia{id: $id, valor: $valor, numeroConta: $numeroConta}';
  }
}