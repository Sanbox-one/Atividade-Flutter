import 'package:flutter/material.dart';
import '../components/textfieldruim.dart';
// pesquisei profundamente sobre como fazer uma tela de login, mas não achei nada que me ajudasse, então... vou deixar isso aqui como um esqueleto, e depois eu tento implementar o login de verdade :D
// Vou tentar algo... 
class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  // vontade de criar um controlador de edção de texto
  final usuarioDanado = TextEditingController();
  final senhaSapeca = TextEditingController();

  void permitirEntrada(){
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea( // vi isso em um forum... https://minecraft.fandom.com/pt/wiki/Colocador_de_blocos confia
        child: Center(
          child:Column(
            children: [
              // Logo
              const SizedBox(height: 50), 
              Image.asset(
                'imagens/logo.png', 
                height: 150,
                width: 150,
              ),

              const SizedBox(height: 50), // espaçamento
              // Saldação "Bem-vindo! :D"
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  "Bem-vindo ao RatterBank! :D",
                  style: TextStyle( fontSize: 16, color: Colors.grey[700]),
                ),
              ),
              const SizedBox(height: 25), // espaçamento
              // Usuário/email com textfield, YEAAH.
              MeumalditinhoTextField(
                controller: usuarioDanado,
                hintText: "Usuário",
                obscureText: false,
              ),

              const SizedBox(height: 15), // espaçamento
              // Senha (Vai ser Resenha_123) USANDO O MALDITO TEXTFIEEEELDDDD
              MeumalditinhoTextField(
                controller: senhaSapeca,
                hintText: "Senha",
                obscureText: true,
              ),
              

              const SizedBox(height: 10), // espaçamento
              // Esqueci minha senha (Vai ser bem util mas vou esquecer de implwmwtar :D)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Esqueceu sua senha?",
                      style: TextStyle(color: const Color.fromARGB(255, 241, 64, 52)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),
              // Botão de login ou  continuar... Na verdade eu não sei              
              // Butumbunitu(
              //   onTap: permitirEntrada,
              // ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/home');
                },
                child: const Text("Entrer"),
              ),
              const SizedBox(height: 50),
              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal: 25.0),
              //   child: Row(
              //     children: [
              //       Expanded(
              //         child: Divider(
              //           thickness: 0.5, color: Color(0xFFF48FB1)
              //         ),
              //       ),
              //       Text("Ou continue com..."),
              //       Expanded(
              //         child: Divider(
              //           thickness: 0.5, color: Color(0xFFF48FB1)
              //         ),
              //       ),
              //     ],
              //   ),
              //),
              // Botão de Goggle + Apple(duvido que isso funcione :D)

              //NÂO È MEMBRO???!!!! SEJA MEMBRO AGORA MESMO!!! (Vai ser só um botão de cadastro ;3)
            ],
          ),
        ),
      ),
    );
  }
}
