import 'package:cloud_firestore/cloud_firestore.dart';

class Mensagens {
  String user = "";
  String friend = "";
  String msg = "";
  DateTime dt = DateTime.now();

  Mensagens();

  Map<String, dynamic> toJson() => {
        'user': user,
        'friend': friend,
        'msg': msg,
        'dt': dt
      };

  // Converte os dados do json (Snapshot) para o objeto [cite: 28]
  Mensagens.fromSnapshot(DocumentSnapshot snapshot)
      : user = snapshot['user'],
        friend = snapshot['friend'],
        msg = snapshot['msg'],
        dt = (snapshot['dt'] as Timestamp).toDate();
}