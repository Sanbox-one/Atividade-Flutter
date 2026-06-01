import 'package:flutter/material.dart';

class QuetoMain extends StatelessWidget{
  const QuetoMain({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text("Cotação")),
      body: Center(
        //Criar botões com lugares onde ir das cotações
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: Text(
                "Selecione a Moeda para Conversão",
                style: TextStyle(
                  fontSize: 16, 
                  fontWeight: FontWeight.bold, 
                  color: Colors.grey, // Troque pela sua cor de texto secundário
                ),
              ),
            ),
            Text("Valor do Dolar para Real"),
            ElevatedButton(
              onPressed:(){
                // Navegar para marte
                Navigator.pushReplacementNamed(context, '/home/quetos/USD');
              },
              child: Text("Dolar para Real",),
            ),
            const SizedBox(height: 10),

            Text("Valor do Euro para Real"),
            ElevatedButton(
              onPressed:(){
                // Navegar para marte
                Navigator.pushReplacementNamed(context, '/home/quetos/EUR');
              },
              child: Text("EUR para Real",),
            ),
          ],
        ),
      ),
    );
  }
}