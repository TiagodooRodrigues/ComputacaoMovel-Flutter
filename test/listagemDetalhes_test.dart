import 'package:flutter_test/flutter_test.dart';
import 'package:projeto/listagemDetalhesScreen.dart';
import 'package:projeto/registo.dart';

void main() {
  test('Testar Share.share', () {
    final Registo registo = Registo("FundamentosProgramação", "Frequência","2023-03-08 15:30",3,"");
    String resultadoEsperado = "Mensagem do Dealer!!\n"
        "Vamos ter avaliação de FundamentosProgramação, em 2023-03-08 15:30, com a dificuldade de 3 numa escala de 1 a 5."
        "\nObservações para esta avaliação: ";
    String resulatdoObtido = mensagemPartilhada(registo);
    expect(resulatdoObtido, resultadoEsperado);
  });
}