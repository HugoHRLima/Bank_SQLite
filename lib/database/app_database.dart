import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:bank/models/contato.dart';
import 'package:bank/models/transferencia.dart';

const _nomeBanco = 'bank.db';
const _versaoBanco = 1;

Database? _database;

/// Abre o banco na primeira chamada e reutiliza a mesma conexão.
Future<Database> getDatabase() async {
  if (_database != null) return _database!;
  _database = await _abrirBanco();
  return _database!;
}

/// Garante que o banco existe antes do app exibir as telas.
Future<void> initDatabase() async {
  await getDatabase();
}

Future<Database> _abrirBanco() async {
  final String caminho = join(await getDatabasesPath(), _nomeBanco);

  return openDatabase(
    caminho,
    version: _versaoBanco,
    onCreate: _criarTabelas,
  );
}

Future<void> _criarTabelas(Database db, int version) async {
  await db.execute('''
    CREATE TABLE transferencias(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      valor REAL NOT NULL,
      numero_conta INTEGER NOT NULL
    )
  ''');

  await db.execute('''
    CREATE TABLE contatos(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      nome TEXT NOT NULL,
      numero_conta INTEGER NOT NULL
    )
  ''');
}

Map<String, dynamic> _mapaParaInsert(Map<String, dynamic> mapa) {
  final copia = Map<String, dynamic>.from(mapa);
  copia.remove('id');
  return copia;
}

Future<int> salvarTransferencia(Transferencia transferencia) async {
  final Database db = await getDatabase();
  return db.insert(
    'transferencias',
    _mapaParaInsert(transferencia.toMap()),
  );
}

Future<List<Transferencia>> buscarTransferencias() async {
  final Database db = await getDatabase();
  final List<Map<String, dynamic>> resultado = await db.query(
    'transferencias',
    orderBy: 'id DESC',
  );

  return resultado.map(Transferencia.fromMap).toList();
}

Future<int> salvarContato(Contato contato) async {
  final Database db = await getDatabase();
  return db.insert(
    'contatos',
    _mapaParaInsert(contato.toMap()),
  );
}

Future<List<Contato>> buscarContatos() async {
  final Database db = await getDatabase();
  final List<Map<String, dynamic>> resultado = await db.query(
    'contatos',
    orderBy: 'nome ASC',
  );

  return resultado.map(Contato.fromMap).toList();
}
