import 'package:hive_flutter/hive_flutter.dart';

class Bancodedados {
  static final Bancodedados instance = Bancodedados._init();
  Bancodedados._init();

  static const String boxAlunos = 'alunos';
  static const String boxUsuarios = 'usuarios';
  static const String boxProfessores = 'professores';
  static const String boxTurmas = 'turmas';
  static const String boxObservacoes = 'observacoes';
  static const String boxPagamentos = 'pagamentos';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(boxAlunos);
    await Hive.openBox(boxUsuarios);
    await Hive.openBox(boxProfessores);
    await Hive.openBox(boxTurmas);
    await Hive.openBox(boxObservacoes);
    await Hive.openBox(boxPagamentos);

    var userBox = Hive.box(boxUsuarios);
    if (userBox.isEmpty) {
      await userBox.put('admin', {'login': 'admin', 'senha': '123'});
    }
  }

  Future<void> create(Map<String, dynamic> row) async {
    var box = Hive.box(boxAlunos);
    int id = DateTime.now().millisecondsSinceEpoch;
    row['id'] = id;
    await box.put(id, row);
  }

  Future<List<Map<String, dynamic>>> readAll() async {
    var box = Hive.box(boxAlunos);
    var lista = box.values.map((e) => Map<String, dynamic>.from(e)).toList();
    lista.sort((a, b) => a['crianca'].toString().compareTo(b['crianca'].toString()));
    return lista;
  }

  Future<List<Map<String, dynamic>>> filtrarAvancado({String? termo, int? turmaId}) async {
    var lista = await readAll();
    if (termo != null && termo.isNotEmpty) {
      lista = lista.where((a) => a['crianca'].toString().toLowerCase().contains(termo.toLowerCase())).toList();
    }
    if (turmaId != null) lista = lista.where((a) => a['turma_id'] == turmaId).toList();
    return lista;
  }

  Future<void> update(Map<String, dynamic> row) async => await Hive.box(boxAlunos).put(row['id'], row);
  Future<void> delete(int id) async => await Hive.box(boxAlunos).delete(id);

  Future<String> lerObservacao(int alunoId, String data) async => Hive.box(boxObservacoes).get("${alunoId}_$data", defaultValue: "");
  Future<void> salvarObservacao(int alunoId, String data, String texto) async {
    var b = Hive.box(boxObservacoes);
    texto.isEmpty ? await b.delete("${alunoId}_$data") : await b.put("${alunoId}_$data", texto);
  }

  Future<void> salvarPagamento(int alunoId, int mes, int ano, bool pago) async => await Hive.box(boxPagamentos).put("${alunoId}_${mes}_$ano", pago);
  Future<bool> verificarPagamento(int alunoId, int mes, int ano) async => Hive.box(boxPagamentos).get("${alunoId}_${mes}_$ano", defaultValue: false);

  Future<bool> validarLogin(String user, String password) async {
    var u = Hive.box(boxUsuarios).get(user);
    return u != null && u['senha'] == password;
  }

  Future<void> criarUsuario(String user, String password) async => await Hive.box(boxUsuarios).put(user, {'login': user, 'senha': password});
  Future<List<Map<String, dynamic>>> listarUsuarios() async => Hive.box(boxUsuarios).values.map((e) => Map<String, dynamic>.from(e)).toList();
  Future<void> deletarUsuario(String login) async => await Hive.box(boxUsuarios).delete(login);

  Future<void> criarProfessor(String nome) async {
    int id = DateTime.now().millisecondsSinceEpoch;
    await Hive.box(boxProfessores).put(id, {'id': id, 'nome': nome});
  }
  Future<List<Map<String, dynamic>>> listarProfessores() async => Hive.box(boxProfessores).values.map((e) => Map<String, dynamic>.from(e)).toList();
  Future<void> deletarProfessor(int id) async => await Hive.box(boxProfessores).delete(id);

  Future<void> criarTurma(Map<String, dynamic> row) async {
    int id = DateTime.now().millisecondsSinceEpoch;
    row['id'] = id;
    await Hive.box(boxTurmas).put(id, row);
  }
  Future<void> updateTurma(Map<String, dynamic> row) async => await Hive.box(boxTurmas).put(row['id'], row);
  Future<List<Map<String, dynamic>>> listarTurmas() async => Hive.box(boxTurmas).values.map((e) => Map<String, dynamic>.from(e)).toList();
  Future<void> deletarTurma(int id) async => await Hive.box(boxTurmas).delete(id);
}