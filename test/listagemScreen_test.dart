import 'package:flutter_test/flutter_test.dart';
import 'package:projeto/listagemScreen.dart';
import 'package:projeto/registo.dart';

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

  test('Testar Ordenacao', () {
    final Registo registo = Registo("FundamentosProgramação", "Frequência","2023-03-13 15:30",3,"");
    final List<Registo> lista = [];
    lista.add(registo);
    final Registo registo2 = Registo("Matematica", "Frequência","2023-03-08 16:30",3,"");
    lista.add(registo2);
    ordernar(lista);
    expect(lista.toString(), "[Frequência de Matematica ás 16:30, Frequência de FundamentosProgramação ás 15:30]");
  });
  test('Testar Data é superior ao de dia de hoje', () {
    final Registo registo = Registo("FundamentosProgramação", "Frequência","2023-03-10 15:30",3,"");
    expect(isValidEditorEliminate(registo), false);
  });
}