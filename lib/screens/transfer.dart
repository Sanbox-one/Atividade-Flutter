// Fazer um sistema de transferência utilizando apis
// Eu não sei como fazer isso, então vou deixar pra depois :D
// api de transferência que eu estou pensando em usar: https://www.bcb.gov.br/api/transferencias/v1/transferencias

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class Transfer extends StatefulWidget {
  const Transfer({super.key});

  @override
  State<Transfer> createState() => _TransferState();
}

class _TransferState extends State<Transfer> {
  // Controladores para capturar o que o usuário digita (útil para quando for fazer a lógica)
  final TextEditingController _chavePixController = TextEditingController();
  final TextEditingController _valorController = TextEditingController();
  Future<void> _abrirVideoYouTube() async {
  final Uri url = Uri.parse('https://www.youtube.com/watch?v=01G6w6dNiTU'); // Cole o link do vídeo aqui
  
  // Verifica se o celular consegue abrir o link antes de tentar
  if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
    throw Exception('Não foi possível abrir o link: $url');
  }
}

  @override
  void dispose() {
    _chavePixController.dispose();
    _valorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nova Transferência"),),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Ícone e Coisas bunitinhas OH MA GAH!!!!!
            const Icon(
              Icons.pix,
              size: 64,
              color: Colors.indigo,
            ),
            const SizedBox(height: 16),
            const Text(
              "Envie dinheiro de forma rápida",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 32),

            // Campo para a Chave Pix / Dados do Destinatário
            // Passei um mês inteiro tentando implementar banco de dados 
            TextField(
              controller: _chavePixController,
              decoration: const InputDecoration(
                labelText: "Chave Pix (E-mail, CPF, Telefone)",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.vpn_key),
              ),
            ),
            const SizedBox(height: 20),

            // Campo para o Valor da trans 
            TextField(
              controller: _valorController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              // Permite apenas números e ponto/vírgula e Backrooms
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
              ],
              decoration: const InputDecoration(
                labelText: "Valor (R\$)",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.attach_money),
                hintText: "0.00",
              ),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 40),

            // Botão de Transferir
            ElevatedButton(
              onPressed: () {
                // Era para ser apenas para test
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("A lógica de transferência será implementada algum dia aqui!"),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFF48FB1),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Continuar para Revisão",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Nâo Sei se vou substituindo o seu botão de 'test')
            TextButton(
              onPressed: () {
                // Descomente a linha abaixo quando configurar suas rotas
                // Navigator.pushNamed(context, '/home');
                _abrirVideoYouTube();
              },
              child: const Text("Test", style: TextStyle(color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }
}

// class Transfer extends StatelessWidget{
//   const Transfer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Transferência")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("Aqui vai ser a tela de Transferência, mas eu não sei como fazer isso ainda :D"),
//             ElevatedButton(
//               onPressed: () {
//                 //Navigator.pushNamed(context, '/home');
//               },
//               child: const Text("test"),
//             ),
//           ],
//         ),
//       ),
//     );
    
//   }
// }