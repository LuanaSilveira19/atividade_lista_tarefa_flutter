import 'package:flutter/material.dart';
import 'package:lista_tarefas/components/editor.dart';
import 'package:lista_tarefas/database/tarefaDao.dart';
import '../../model/tarefa.dart';

class FormTarefa extends StatefulWidget {
  final Tarefa? tarefa;
  FormTarefa({this.tarefa});
  @override
  State<StatefulWidget> createState() {
    return FormTarefaState();
  }
}

class FormTarefaState extends State<FormTarefa> {
  TextEditingController _controllerDescricao = TextEditingController();
  TextEditingController _controllerObservacao = TextEditingController();
  int? _id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Formulário de tarefa",
          style: TextStyle(color: Color(0XFF4A2E2A)),
        ),
        backgroundColor: Color(0xFFC97B63),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          criarTarefa(context);
        },
        backgroundColor: Color(0xFFA14F3D),
        child: Icon(Icons.save, color: Colors.white),
      ),
      body: Column(
        children: <Widget>[
          Editor(
            _controllerDescricao,
            "Tarefa",
            "Informe o título da tarefa",
            Icons.task_alt,
          ),
          Editor(
            _controllerObservacao,
            "Observação",
            "Informe a observação da tarefa",
            Icons.article_outlined,
          ),
        ],
      ),
    );
  }

  void criarTarefa(BuildContext context) {
    Tarefadao _dao = Tarefadao();
    if (_id != null) {
      final _tarefa = Tarefa(
        _id!,
        widget.tarefa!.status,
        _controllerDescricao.text,
        _controllerObservacao.text,
      );
      _dao.update(_tarefa).then((id) => Navigator.pop(context));
    } else {
      final _tarefa = Tarefa(
        0,
        0,
        _controllerDescricao.text,
        _controllerObservacao.text,
      );
      _dao.add(_tarefa).then((id) => Navigator.pop(context));
    }
    final SnackBar barraSnack = SnackBar(
      content: Text("Processo realizado com sucesso"),
    );
    ScaffoldMessenger.of(context).showSnackBar(barraSnack);
  }

  @override
  void initState() {
    super.initState();
    if (widget.tarefa != null) {
      _id = widget.tarefa!.id;
      _controllerDescricao.text = widget.tarefa!.descricao;
      _controllerObservacao.text = widget.tarefa!.obs;
    }
  }
}
