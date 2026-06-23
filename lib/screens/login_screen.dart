import 'package:flutter/material.dart';
import '../services/auth_service.dart';

import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
final cpfMask = MaskTextInputFormatter(
  mask: '###.###.###-##',
  filter: {"#": RegExp(r'[0-9]')},
);

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController cpfController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // FUNDO
          Container(
            width: double.infinity,
            height: double.infinity,
            color: const Color(0xFFB84F4F),
          ),

          // MANCHA 1
          Positioned(
            top: -100,
            right: -80,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // MANCHA 2
          Positioned(
            top: 180,
            left: -90,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.04),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // MANCHA 3
          Positioned(
            bottom: -120,
            right: -60,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                shape: BoxShape.circle ,
              ),
            ),
          ),

          // MANCHA 4
          Positioned(
            bottom: 180,
            left: -50,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.04),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // CONTEÚDO
          Center(
            child: SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 25),
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 20,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    
                    // CÍRCULO DA LOGO
                    Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        color: const Color(0xFFB84F4F).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "LOGIN",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFB84F4F),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // CPF
                    TextField(
                      controller: cpfController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [cpfMask],
                      decoration: InputDecoration(
                        labelText: "CPF",
                        prefixIcon: const Icon(Icons.person),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // SENHA
                    TextField(
                      controller: senhaController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: "Senha",
                        prefixIcon: const Icon(Icons.lock),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // BOTÃO ENTRAR
                    SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () 
                             async {
                              if (cpfController.text.isEmpty || senhaController.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                content: Text('Preencha CPF e Senha'),
                            ),
                         );
                          return;
                        }
                            try {
                            await AuthService().loginComCpf(
                            cpf: cpfController.text.trim(),
                            senha: senhaController.text.trim(),
                            );

                            Navigator.pushReplacementNamed(context, '/home');
                            } catch (e) {
                          print(e);

                          ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('$e')),
                        );
                      }
                        },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFB84F4F),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text("Entrar"),
                          ),
                        ),

                        const SizedBox(height: 15),

                    // BOTÃO CADASTRAR
                    
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                               Navigator.pushNamed(context, '/register');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFB84F4F),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text("Cadastre-se"),
                          ),
                        ),

                        const SizedBox(height: 15),
                    
                    // REDEFINIR SENHA
                    SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                               Navigator.pushNamed(context, '/forgot-password');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFB84F4F),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text("Redefinir Senha"),
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}