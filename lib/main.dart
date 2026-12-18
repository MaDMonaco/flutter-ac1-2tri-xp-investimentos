
import 'package:flutter/material.dart';
import 'widgets/custom_textfield.dart';
import 'widgets/custom_button.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MinhaTela(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MinhaTela extends StatefulWidget {
  const MinhaTela({super.key});

  @override
  State<MinhaTela> createState() => _MinhaTelaState();
}

class _MinhaTelaState extends State<MinhaTela> {
  final valorInicialController = TextEditingController();
  final aporteMensalController = TextEditingController();
  final taxaJurosController = TextEditingController();
  final quantidadeMesesController = TextEditingController();
  final metaFinanceiraController = TextEditingController();

  bool camposPreenchidos = true;
  double montante = 0;
  double total = 0;
  double lucro = 0;
  double valorInicial = 0;
  double taxaJuros = 0;
  double meses = 0;
  double aporteMensal = 0;
  double objetivo = 0;

  String meta = "";
  String perfil = "";
  String resultado = "";

  void mostrarToast(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void mostrarAlert() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Você confirma?'),
          content: Text('Deseja limpar tudo ou continuar??'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: limpar,
              child: const Text('Limpar tudo'),
            ),
            TextButton(
              onPressed: exemplo,
              child: const Text('Carregar exemplo'),
            )
          ],
        );
      },
    );
  }

  void getvalores() {
    
   camposPreenchidos = true;
    
    final P = double.tryParse(valorInicialController.text);
    final t = double.tryParse(quantidadeMesesController.text);
    final aporte = double.tryParse(aporteMensalController.text);
    final intuito = double.tryParse(metaFinanceiraController.text);
    final i = double.tryParse(taxaJurosController.text);

    if(P == null || t == null || aporte == null || intuito == null || i == null){
       camposPreenchidos = false;
       return;
    }
    
    setState(() {
      valorInicial = P;
      taxaJuros = (i/100);
      meses = t;
      aporteMensal = aporte;
      objetivo = intuito;
    });
  }

  void montanteFinal(P, i, t) {
    setState(() {
      montante = P * (pow((1 + i), t));
    });
  }

  void totalInvestido(valorInicial, aporteMensal, quantidadeMeses) {
    setState(() {
      total = valorInicial + (aporteMensal * quantidadeMeses);
    });
  }

  void lucroObtido() {
    setState(() {
      lucro = (montante - total);
    });
  }

  void metaFinanceira(metaFinanceira) {
    setState(() {
      if (montante >= metaFinanceira) {
        meta = "Meta alcançada";
      } else {
        meta =
            "Faltam RS ${(metaFinanceira - montante).toStringAsFixed(2)} para atingir a meta";
      }
    });
  }

  void perfilFinanceiro(juros) {
    juros = (juros*100);
    setState(() {
      if (juros < 0.5) {
        perfil = "Perfil Conservador";
      } else if (juros >= 0.5 && juros <= 1.5) {
        perfil = "Perfil Moderado";
      } else if (juros > 1.5) {
        perfil = "Perfil Agressivo";
      }
    });
  }

  void calcular() {
    getvalores();

    if (camposPreenchidos == false) {
      mostrarToast("Preencha todos os campos");
      return;
    } else if (valorInicial < 0 ||
        aporteMensal < 0 ||
        taxaJuros <= 0 ||
        meses <= 0 ||
        objetivo < 0){
      mostrarToast("Valores inválidos");
      return;
    } else {
      mostrarToast('Simulação realizada com sucesso');

      montanteFinal(valorInicial, taxaJuros, meses);
      totalInvestido(valorInicial, aporteMensal, meses);
      lucroObtido();
      metaFinanceira(objetivo);
      perfilFinanceiro(taxaJuros);

      setState(() {
        resultado =
            "Montante obtido: ${montante.toStringAsFixed(2)}\n"
            "Total investido: ${total.toStringAsFixed(2)}\n"
            "Lucro obtido: ${lucro.toStringAsFixed(2)}\n"
            "${meta}\n${perfil}";
      });
    }
  }

  void limpar() {
    valorInicialController.clear();
    aporteMensalController.clear();
    taxaJurosController.clear();
    quantidadeMesesController.clear();
    metaFinanceiraController.clear();

    mostrarToast('Dados removidos com sucesso');

    setState(() {
      montante = 0;
      total = 0;
      lucro = 0;
      valorInicial = 0;
      taxaJuros = 0;
      meses = 0;
      aporteMensal = 0;
      objetivo = 0;
      meta = "";
      perfil = "";
      resultado = "";
    });
    Navigator.pop(context);
  }

  void exemplo() {
    valorInicial = 1000;
    taxaJuros = (1.2/100);
    meses = 24;
    aporteMensal = 500;
    objetivo = 30000;

     valorInicialController.text = "1000";
     aporteMensalController.text = "500";
     taxaJurosController.text = "1.2";
     quantidadeMesesController.text = "24";
     metaFinanceiraController.text = "30000";

    montanteFinal(valorInicial, taxaJuros, meses);
    totalInvestido(valorInicial, aporteMensal, meses);
    lucroObtido();
    metaFinanceira(objetivo);
    perfilFinanceiro(taxaJuros);

    mostrarToast('Dados de exemplo carregados');

    setState(() {
      resultado =
          "EXEMPLO CARREGADO:\n"
          "Montante obtido: ${montante.toStringAsFixed(2)}\n"
          "Total investido: ${total.toStringAsFixed(2)}\n"
          "Lucro obtido: ${lucro.toStringAsFixed(2)}\n"
          "${meta}\n${perfil}";
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 213, 213, 213),
        title: Text('XP Investimentos'),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            texto(
              label: 'Valor Inicial',
              controller: valorInicialController,
              icon: Icons.money,
            ),
            SizedBox(height: 5),

            texto(
              label: 'Aporte Mensal',
              controller: aporteMensalController,
              icon: Icons.money_outlined,
            ),
            SizedBox(height: 5),

            texto(
              label: 'Taxa de Juros (%)',
              controller: taxaJurosController,
              icon: Icons.percent,
            ),
            SizedBox(height: 5),

            texto(
              label: 'Quantidade de Meses',
              controller: quantidadeMesesController,
              icon: Icons.calendar_month,
            ),
            SizedBox(height: 5),

            texto(
              label: 'Meta financeira',
              controller: metaFinanceiraController,
              icon: Icons.note,
            ),
            SizedBox(height: 5),

            botao(
              texto: 'Calcular',
              onPressed: calcular,
              cor: Colors.green,
            ),
            SizedBox(height: 5),

            botao(
              texto: 'Limpar Dados',
              onPressed: mostrarAlert,
              cor: Colors.red,
            ),
            SizedBox(height: 5),

            Text(resultado)
          ],
        ),
      ),
    );
  }
}
