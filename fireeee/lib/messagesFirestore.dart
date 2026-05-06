import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'models/mensagens.dart';

// Se der erro nos widgets abaixo, verifique se a pasta 'widgets' está correta
import 'widgets/widgetsInput.dart'; 
import 'widgets/widgetsButton.dart';
import 'widgets/widgetsTexto.dart';

class MensagensFirestore extends StatefulWidget {
  final String user;
  final String friend;
  MensagensFirestore(this.user, this.friend);

  @override
  _MensagensFirestoreState createState() => _MensagensFirestoreState();
}

class _MensagensFirestoreState extends State<MensagensFirestore> {
  final _friend = TextEditingController();
  final _user = TextEditingController();
  final _msg = TextEditingController();
  List<Mensagens> _resultsList = []; 

  @override
  void initState() {
    super.initState();
    _user.text = widget.user;
    _friend.text = widget.friend;
    _buscaRegistro(); // Já busca ao abrir a tela [cite: 30]
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mensagens")),
      body: _body(),
    );
  }

  _body() {
    return ListView(
      padding: EdgeInsets.all(9),
      children: [
        Textos("Conversas com: ${_friend.text}"),
        InputTextos("", "Digite a mensagem:", controller: _msg),
        Botoes("Enviar", onPressed: () => _clicksend(context)),
        Botoes("Atualizar", onPressed: _buscaRegistro),
        const Divider(),
        // Mostra as mensagens buscadas
        ..._resultsList.map((m) => ListTile(
          title: Text(m.msg),
          subtitle: Text("De: ${m.user} em ${m.dt}"),
        )).toList(),
      ],
    );
  }

  // Lógica de Enviar (POST) para o Firestore [cite: 32]
  void _clicksend(BuildContext ctx) {
    if (_msg.text.isEmpty) return;

    final m = Mensagens();
    m.user = _user.text;
    m.friend = _friend.text;
    m.msg = _msg.text;
    m.dt = DateTime.now();

    // Adiciona na coleção 'mensagens'
    FirebaseFirestore.instance.collection('mensagens').add(m.toJson());
    
    _msg.clear();
    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text("Enviado!")));
    _buscaRegistro(); 
  }

  // Lógica de Buscar (GET) com Filtro [cite: 39, 41]
  void _buscaRegistro() async {
    // Filtra por 'user' e 'friend' conforme o PDF [cite: 41]
    var data = await FirebaseFirestore.instance
        .collection('mensagens')
        .where('user', isEqualTo: _user.text)
        .where('friend', isEqualTo: _friend.text)
        .limit(100)
        .get();

    setState(() {
      _resultsList = data.docs.map((doc) => Mensagens.fromSnapshot(doc)).toList();
    });
  }
}