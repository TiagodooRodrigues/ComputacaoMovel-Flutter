
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:projeto/registo.dart';
import 'package:share/share.dart';

class listagemAvaliacaoDetalhesScreen extends StatefulWidget {
  const listagemAvaliacaoDetalhesScreen({Key? key, required this.listaRegistos, required this.index}):super (key: key);
  final  List<Registo> listaRegistos;
  final  index;
  @override
  State<listagemAvaliacaoDetalhesScreen> createState() => _listagemAvaliacaoDetalhesScreenState();
}
class _listagemAvaliacaoDetalhesScreenState extends State<listagemAvaliacaoDetalhesScreen> {
  var avaliacao;
  @override
  void initState(){
    avaliacao = widget.listaRegistos[widget.index];
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text("Detalhes da Avaliação"),
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.of(context).pop(),
            )
        ),
        body: Column(
          children: [
            Center(child: Text("Disciplina: " + avaliacao.disciplina)),
            Center(child: Text("Tipo : "+ avaliacao.avaliacao)),
            Center(child: Text("Data : "+ avaliacao.data)),
            Center(child: Text("Dificuldade : " + avaliacao.dificuldade.toString())),
            Center(child: Text("Observações : " + avaliacao.observacoes)),
            FloatingActionButton(onPressed: () {
              Share.share(mensagemPartilhada(avaliacao));
            },
            child: Icon(Icons.share),)
          ],
        ),
      ),
    );
  }
}
  String mensagemPartilhada(Registo avaliacao) {
    return ("Mensagem do Dealer!!\n"
        "Vamos ter avaliação de ${avaliacao.disciplina}, em ${avaliacao.data}, com a dificuldade de ${avaliacao.dificuldade} numa escala de 1 a 5."
        "\nObservações para esta avaliação: ${avaliacao.observacoes}");
  }
