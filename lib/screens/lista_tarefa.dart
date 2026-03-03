import 'package:flutter/material.dart';
import 'package:lista_tarefas/database/tarefaDao.dart';
import '../../model/tarefa.dart';
import 'form_tarefa.dart';

// class ListaTarefa extends StatelessWidget {
class ListaTarefa extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // Tarefadao db = Tarefadao();
    // db.add(Tarefa(0, 0, 'Tarefa 1', 'obs da tarefa')).then((id) {
    //   print('ID tarefa: ' + id.toString());
    // });
    // db.findAll().then((tarefa) => tarefa.toString());
    return ListaTarefaState();
  }
}

class ListaTarefaState extends State<ListaTarefa> {
  List<Tarefa> _tarefas = [];
  Tarefadao db = Tarefadao();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Lista de tarefas",
          style: TextStyle(color: Color(0XFF4A2E2A)),
        ),
        backgroundColor: Color(0xFFC97B63),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final Future valorFuturo = Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return FormTarefa();
              },
            ),
          );
          valorFuturo.then((x) {
            setState(() {});
          });
        },
        backgroundColor: Color(0xFFA14F3D),
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(12),
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<List<Tarefa>>(
                initialData: [],
                future: db.findAll(),
                builder: (context, snapshot) {
                  switch (snapshot.connectionState) {
                    case ConnectionState.done:
                      if (snapshot.data != null) {
                        List<Tarefa>? tarefas = snapshot.data;
                        return ListView.builder(
                          padding: EdgeInsetsGeometry.all(8),
                          itemCount: tarefas?.length,
                          itemBuilder: (context, index) {
                            return ItemTarefa(tarefas![index]);
                          },
                        );
                      } else {
                        return Center(child: Text('Carregando dados...'));
                      }
                    default:
                      return Center(child: Text('Carregando dados2...'));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ItemTarefa extends StatelessWidget {
  final Tarefa _tarefa;
  ItemTarefa(this._tarefa);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFFE7C2B8),
      child: ListTile(
        leading: Icon(Icons.add_circle_outline, color: Color(0xFF4A2E2A)),
        title: Text(
          this._tarefa.descricao,
          style: TextStyle(color: Color(0xFF4A2E2A)),
        ),
        subtitle: Text(
          this._tarefa.obs,
          style: TextStyle(color: Color(0xFF4A2E2A)),
        ),
      ),
    );
  }
}
