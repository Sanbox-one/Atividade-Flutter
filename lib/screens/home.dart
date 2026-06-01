import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
//testando se o hot reload funciona, e parece que sim :D
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home"),automaticallyImplyLeading: false,),
      body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start, 
            children: <Widget>[
              const SizedBox(height: 30),

              Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                color: Colors.grey[400], // Fundo da área de conta
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Bem-vindo ao Banco Digital!", style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 10),
                    const Text("CONTA >", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    const Text("R\$ 0,00", style: TextStyle( backgroundColor: Color(0xFFF48FB1), color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                          Column(
                            children: [
                              _buildSmallButton("¢", () => Navigator.pushNamed(context, '/home/quetos')),
                              const SizedBox(width: 10),
                              _TextButton("Cotação"),
                            ]
                          ),

                          const SizedBox(width: 20), // MUIIIIIIIIIIIIIITO codigo e pouca logica... estou com preguiça em pensar. 

                          Column(children: [
                              _buildSmallButton("↹", () => Navigator.pushNamed(context, '/home/transfer')),
                              const SizedBox(width: 10),
                              _TextButton("Transferências")
                          ],),
                        
                      ],
                    ),

                  ],
                ),
              ),
      
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/');
                },
                child: const Text("splash"),
              ),
              // ElevatedButton(
              //   onPressed: () {
              //     Navigator.pushNamed(context, '/home/quetos');
              //   },
              //   child: const Text("Cotação do Queijo"),
              // ),
              // ElevatedButton(
              //   onPressed: () {
              //     Navigator.pushNamed(context, '/home/transfer');
              //   },
              //   child: const Text("Transferências"),
              // ),
            ],
          ),
          //child: Text("Bem-vindo ao Banco Digital!")
        
        ),
    );
  }
}

Widget _TextButton(String label){ // Tou com sono
  return Container(
      padding: EdgeInsets.zero,
      child: Text(
        label,
        textAlign: TextAlign.center, // Centraliza o texto no espaço do Expanded
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14, // Um pouco menor para caber melhor
          fontWeight: FontWeight.bold,
        ),
      ),
    );
}

Widget _buildSmallButton(String label, VoidCallback onPressed) {
  return SizedBox(
    width: 60,
    height: 40,
    child: ElevatedButton(
      
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF48FB1), // Botão cinza escuro
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      onPressed: onPressed,
      child: Text(label,style: const TextStyle(fontSize: 30, color: Colors.white),),
    ),
  );
}
