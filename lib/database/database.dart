import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

Future<Database> getDatabase() async {
  String tableSql =
      'CREATE TABLE tarefas('
      'id INTEGER PRIMARY KEY AUTOINCREMENT, '
      'descricao TEXT, '
      'obs TEXT, '
      'status INTEGER )';

  String path = join(await getDatabasesPath(), 'dbtarefas.db');

  return openDatabase(
    path,
    onCreate: (db, version) async {
      await db.execute(tableSql);
      print('tabela criada');
    },
    version: 1,
  );
}
