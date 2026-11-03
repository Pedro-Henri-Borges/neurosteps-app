import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NeuroSteps',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF2E6F8), // Fundo lilás suave
        textTheme: GoogleFonts.poppinsTextTheme(
          ThemeData.light().textTheme,
        ),
        useMaterial3: true,
      ),
      home: const WelcomeNewScreen(),
    );
  }
}

class WelcomeNewScreen extends StatelessWidget {
  const WelcomeNewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2E6F8),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 420),
          clipBehavior: Clip.none, // Permite que a nuvem saia ligeiramente para fora do topo se necessário
          decoration: BoxDecoration(
            color: const Color(0xFFF2E6F8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 25,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // ==========================================
              // 1. CAMADA DA NUVEM NO TOPO
              // ==========================================
              Positioned(
                top: -170, // Colocada exatamente no limite superior
                left: 0,
                right: 0,
                child: Image.asset(
                  'assets/nuvens.png',
                  fit: BoxFit.fitWidth,
                  errorBuilder: (context, error, stackTrace) {
                    return const Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Text(
                        '[ Erro: Verifique se nuvens.png está na pasta assets ]',
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    );
                  },
                ),
              ),

              // ==========================================
              // 2. CONTEÚDO CENTRAL (Textos e botão)
              // ==========================================
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 300),

                      // Título com destaque de fundo ciano da paleta (#B3EBF2)
                      Stack(
                        children: [
                          Positioned(
                            top: 4,
                            left: 0,
                            child: Container(
                              width: 250,
                              height: 28,
                              decoration: BoxDecoration(
                                color: const Color(0xFFB3EBF2),
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                          const Text(
                            'Uma descoberta\na cada dia',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF8635D0), // Roxo principal (#8635D0)
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      // Subtítulo descritivo
                      const Text(
                        'Aprenda, observe e organize\ndescobertas sobre sua criança.',
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFF8635D0),
                          height: 1.4,
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Botão com a cor coral da paleta (#FE818B)
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFE818B),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            'Começar Jornada',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ==========================================
              // 3. CAMADA DA BORDA BRANCA (Controlo independente do arco)
              // ==========================================
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                height: 300,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(200),
                      topRight: Radius.circular(200),
                    ),
                  ),
                ),
              ),

              // ==========================================
              // 4. CAMADA DA IMAGEM DO PÉ (Controlo independente do boneco)
              // ==========================================
              Positioned(
                bottom: -70,
                left: 0,
                right: 0,
                height: 300,
                child: Center(
                  child: Image.asset(
                    'assets/ilustracao_pe.png',
                    height: 300,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Text(
                        '[ Coloque ilustracao_pe.png na pasta assets ]',
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}