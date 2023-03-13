import 'package:flutter_test/flutter_test.dart';
import 'package:projeto/listagemDetalhesScreen.dart';
import 'package:projeto/registo.dart';
import 'package:projeto/dashboardScreen.dart';

void main() {
  test("Teste ao construtor Registo",() {
    final Registo registo = Registo("FundamentosProgramação", "Frequência","2023-03-08 15:30",3,"");
    String apresentacao = "Data : 2023-03-08 15:30 \nDificuldade: 3";
    expect(apresentacao,registo.apresentacao());
    String fraseToString = "Frequência de FundamentosProgramação ás 15:30";
    expect(registo.toString(), fraseToString);
    String disciplina = "FundamentosProgramação";
    expect(disciplina, registo.disciplina);
    String tipo = "Frequência";
    expect(tipo, registo.avaliacao);
    String data = "2023-03-08 15:30";
    expect(data, registo.data);
    int dificuldade = 3;
    expect(dificuldade, registo.dificuldade);
    String observacoes = "";
    expect(observacoes, registo.observacoes);
  });
}