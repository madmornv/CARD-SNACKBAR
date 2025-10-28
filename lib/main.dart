import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp()); //inicia la app llamando el widget raiz
}

//Widget raíz de la aplicación
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(  //define el tema global de la app (colores,tipografia,etc)
      debugShowCheckedModeBanner: false, // quita la cinta roja de "debug"
      title: 'card_snackbar',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black, // fondo negro
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF8A2BE2), // morado neón
          secondary: const Color(0xFFBA55D3),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white), // texto blanco
        ),
      ),
      home: const HomePage(),
    );
  }
}

// Página principal de mi app
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  //  card con imagen y snackbar
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aparatos Tecnológicos'),
        centerTitle: true,
        backgroundColor: const Color(0xFF8A2BE2), // morado neón
      ),
      body: Center(
        child: GestureDetector /*detecta los toques a la card "click"*/(
          onTap: () {
            // snackbar al presionar la card
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(  /*aviso flotante*/
                content: Text('¡Has seleccionado el PORTATIL!'),
                backgroundColor: Colors.deepPurple,
                behavior: SnackBarBehavior.floating,
                duration: Duration(seconds: 2),
              ),
            );
          },
          child: Card(          //se crea la card
            color: const Color(0xFF1A1A1A), // gris oscuro elegante
            elevation: 10,
            shadowColor: const Color(0xFF8A2BE2).withOpacity(0.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: SizedBox(
              width: 250,
              height: 300,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  //imagen
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.network(           //IMG
                      'data:image/jpeg;base64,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',
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'PORTATIL',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'El mejor del mercado y con las mejores prestaciones para tus necesidades diarias.',
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
