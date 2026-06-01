// O clasico crtc crtv, mas mudando coisazinhas, como minha vontade de dormir e ainda ter coisas para fazer.

import 'package:flutter/material.dart';
import 'package:live_currency_rate/live_currency_rate.dart';

class CursedService {
  Future<double> getUsdToBrl() async {
    try {
      final rateResult = await LiveCurrencyRate.convertCurrency(
       "EUR",
       "BRL",
        1,
      );
      return rateResult.result;
    } catch (e) {
      Text("Erro ao buscar cotação: $e");
      return 5.90; // Um valor de temporizament casu ago deia errado
    }
  }
}

// --------- TENHO   QUE  TERMINAR ISSSSOOOOOO aaaaaaaa -------
class QueijoScreen2 extends StatefulWidget{
  const QueijoScreen2({super.key});

  @override
  State<QueijoScreen2> createState () => _QueijoScreen2State();
}

class _QueijoScreen2State extends State<QueijoScreen2>{
  final service = CursedService();
  final TextEditingController _valController = TextEditingController(); // Pelo visto isso tá fora de controle

  // variaveis ssss es
  double? cotacao;
  double valorConvertido = 0.0;

  @override
  void initState() {
    super.initState();
    carregarCotacao();
  }
  @override
  void dispose() {
    _valController.dispose(); // Nada vai vazar tanto quanto minhas  lagrimas
    super.dispose();
  }

  Future<void> carregarCotacao() async {
    final valor = await service.getUsdToBrl();

    setState(() {
      cotacao = valor;
    });
  }
  // Função que faz o cálculo quando o usuário digita
  void calcularConversao(String text) {
    if (text.isEmpty || cotacao == null) {
      setState(() {
        valorConvertido = 0.0;
      });
      return;
    }
  // Substitui vírgula por ponto caso o usuário digite no padrão Braaaaaaaaaaasikllllllllllllllllllllll
    final input = double.tryParse(text.replaceAll(',', '.')); 
    if (input != null) {
      setState(() {
        valorConvertido = input * cotacao!;
      });
    }
  }
  // Estou a 3 horas de acabar o prazo de entrega e não fiz o nada praticamente
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cotações Euro pra Real")),
      body: Center(
        // Criar coisa de cotação (muita resenha e pouca ação)
        child: SingleChildScrollView( // Evita erro de overflow se o teclado subir para o espaço
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Exibição do Status da Cotação Atual
              cotacao == null
                  ? const CircularProgressIndicator()
                  : Text(
                      'Cotação Atual: EUR 1 = BRL R\$ ${cotacao!.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
              const SizedBox(height: 30),

              // Campo de Entrada do Usuário
              TextField(
                controller: _valController,
                onChanged: calcularConversao, // vai ver quem è de campo verde
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFF48FB1), 
                  labelText: "Digite o valor em Euro",
                  labelStyle: const TextStyle(color: Colors.white),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                textAlign: TextAlign.center,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              const SizedBox(height: 30),

              // Resultado da Conversão
              const Text(
                "Valor em Real (BRL):",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              Text(
                'R\$ ${valorConvertido.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 32, 
                  fontWeight: FontWeight.bold, 
                  color: Colors.pink[400],
                ),
              ),
              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  // Aqui futuramente você pode ser o butão de tocar musica... Tlvez nah
                  
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink[100],
                  foregroundColor: Colors.black87,
                ),
                child: const Text("Test"),
              ),
            ],
          ),
        ),
      ),
    );}}