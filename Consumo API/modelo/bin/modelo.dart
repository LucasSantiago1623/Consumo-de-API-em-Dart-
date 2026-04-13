import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:modelo/modelo.dart';
 

const urlApi = 'https://www.thesportsdb.com/api/v1/json/3/search_all_teams.php?s=Soccer&c=Switzerland';
const arquivo = 'backup_api.json';
 

 
Future<void> sincronizar() async {
  print('Conectando à API...');
  try {
    final res = await http.get(Uri.parse(urlApi));
 
    if (res.statusCode != 200) {
      print('Erro ao acessar a API (status ${res.statusCode}).');
      return;
    }
 
    final decoded = jsonDecode(res.body);
    final teams = decoded['teams'];
 
    if (teams == null) {
      print('Nenhum dado retornado pela API.');
      File(arquivo).writeAsStringSync(jsonEncode([]));
      return;
    }
 

    final lista = (teams as List).map((e) => Liga.fromJson(e)).toList();
    _salvar(lista);
 
    print('Dados baixados e salvos com sucesso! (${lista.length} times)');
  } catch (e) {
    print('Falha na sincronização: $e');

    if (!File(arquivo).existsSync()) {
      File(arquivo).writeAsStringSync(jsonEncode([]));
    }
  }
}
 

 
List<Liga> _ler() {
  if (!File(arquivo).existsSync()) return [];
  try {
    final conteudo = File(arquivo).readAsStringSync();
    if (conteudo.trim().isEmpty) return [];
    final lista = jsonDecode(conteudo) as List;
    return lista.map((e) => Liga.fromJson(e as Map<String, dynamic>)).toList();
  } catch (e) {
    print('Erro ao ler arquivo: $e');
    return [];
  }
}
 
void _salvar(List<Liga> lista) {
  File(arquivo)
      .writeAsStringSync(jsonEncode(lista.map((e) => e.toJson()).toList()));
}
 

 
void listar() {
  final lista = _ler();
  if (lista.isEmpty) {
    print('Nenhum time encontrado.');
    return;
  }
  print('\n${'─' * 60}');
  for (int i = 0; i < lista.length; i++) {
    print('${i + 1}. ${lista[i]}');
  }
  print('${'─' * 60}');
  print('Total: ${lista.length} times.');
}
 
void pesquisar() {
  stdout.write('\nDigite o nome (ou parte dele): ');
  final termo = stdin.readLineSync()!.toLowerCase().trim();
 
  final resultados = _ler()
      .where((t) =>
          t.nome.toLowerCase().contains(termo) ||
          t.estadio.toLowerCase().contains(termo) ||
          t.cidade.toLowerCase().contains(termo))
      .toList();
 
  if (resultados.isEmpty) {
    print('Nenhum resultado encontrado para "$termo".');
    return;
  }
 
  print('\n${'─' * 60}');
  for (var t in resultados) {
    print(t);
  }
  print('${'─' * 60}');
  print('${resultados.length} resultado(s) encontrado(s).');
}
 
void deletar() {
  final lista = _ler();
  if (lista.isEmpty) {
    print('A lista já está vazia.');
    return;
  }
 
  print('\n${'─' * 60}');
  for (int i = 0; i < lista.length; i++) {
    print('${i + 1}. ${lista[i].nome} — ${lista[i].estadio}');
  }
  print('${'─' * 60}');
 
  stdout.write('Digite o número do time a deletar: ');
  final entrada = stdin.readLineSync()!.trim();
  final n = int.tryParse(entrada);
 
  if (n == null || n < 1 || n > lista.length) {
    print('Número inválido.');
    return;
  }
 
  final removido = lista[n - 1].nome;
 

  lista.removeAt(n - 1);

  _salvar(lista);
 
  print('Time "$removido" removido com sucesso!');
}
 

 
void main() async {
  print('=== Gerenciador de Times de Futebol — TheSportsDB ===\n');
 
  await sincronizar();

  while (true) {
    print('1 - Listar todos os times');
    print('2 - Pesquisar time');
    print('3 - Deletar time');
    print('4 - Sair');
    stdout.write('Opção: ');
 
    final op = stdin.readLineSync()!.trim();
 
    switch (op) {
      case '1':
        listar();
      case '2':
        pesquisar();
      case '3':
        deletar();
      case '4':
        print('Encerrando programa.');
        return;
      default:
        print('Opção inválida. Tente novamente.');
    }
  }
}
 