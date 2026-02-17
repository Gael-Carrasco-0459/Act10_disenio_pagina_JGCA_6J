import 'package:flutter/material.dart';

void main() => runApp(const SpideySaurusApp());

class SpideySaurusApp extends StatelessWidget {
  const SpideySaurusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spidey-Saurus',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text('Spidey-Saurus', style: TextStyle(color: Colors.white)),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.account_circle, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Container(
            color: Colors.yellow,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                _NavBarItem(title: 'Inicio'),
                _NavBarItem(title: 'Productos'),
                _NavBarItem(title: 'Conócenos'),
              ],
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.black,
              width: double.infinity,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Text(
                        'Juguetes',
                        style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                    ),
                    
                    // GRID DE TARJETAS INDIVIDUALES
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      padding: const EdgeInsets.all(15), // Separación externa
                      mainAxisSpacing: 15, // Espacio vertical entre tarjetas
                      crossAxisSpacing: 15, // Espacio horizontal entre tarjetas
                      children: const [
                        DinoCard(
                          imageUrl: 'https://raw.githubusercontent.com/Gael-Carrasco-0459/Act10_disenio_pagina_JGCA_6J/refs/heads/main/61IaH3HKgdL._AC_UF894%2C1000_QL80_.jpg',
                          nombre: 'T-Rex',
                        ),
                        DinoCard(
                          imageUrl: 'https://raw.githubusercontent.com/Gael-Carrasco-0459/Act10_disenio_pagina_JGCA_6J/refs/heads/main/712-F1uIWBL.jpg',
                          nombre: 'Triceratops',
                        ),
                        DinoCard(
                          imageUrl: 'https://raw.githubusercontent.com/Gael-Carrasco-0459/Act10_disenio_pagina_JGCA_6J/refs/heads/main/61YzH1ITNiS.jpg',
                          nombre: 'Velociraptor',
                        ),
                        DinoCard(
                          imageUrl: 'https://raw.githubusercontent.com/Gael-Carrasco-0459/Act10_disenio_pagina_JGCA_6J/refs/heads/main/71nUD4SpNHL._AC_UF894%2C1000_QL80_.jpg',
                          nombre: 'Brachiosaurus',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Footer
// 4. Footer actualizado
Container(
  color: Colors.white,
  width: double.infinity, 
  padding: const EdgeInsets.symmetric(vertical: 10),
  child: Column(
    children: <Widget>[
      // Imagen de internet pequeña en lugar del icono
      Container(
        width: 40, // Ajusta el tamaño aquí
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5), // Bordes ligeramente redondeados
        ),
        child: Image.network(
          'https://raw.githubusercontent.com/Gael-Carrasco-0459/Act10_disenio_pagina_JGCA_6J/refs/heads/main/%5BCITYPNG.COM%5DHD%20Jurassic%20Park%20Logo%20Transparent%20Background%20-%202000x2000.png', // Ejemplo de un logo de dinosaurio
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, color: Colors.red),
        ),
      ),
      const SizedBox(height: 5),
      const Text(
        'Jesus Gael Carrasco Avitia',
        style: TextStyle(
          color: Colors.black, 
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    ],
  ),
),
        ],
      ),
    );
  }
}

// Widget NavBar con Hover (Sin cambios significativos)
class _NavBarItem extends StatefulWidget {
  final String title;
  const _NavBarItem({super.key, required this.title});
  @override
  State<_NavBarItem> createState() => _NavBarItemState();
}

class _NavBarItemState extends State<_NavBarItem> {
  Color _textColor = Colors.black;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _textColor = Colors.orange),
      onExit: (_) => setState(() => _textColor = Colors.black),
      child: TextButton(
        onPressed: () {},
        child: Text(widget.title, style: TextStyle(color: _textColor, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

// WIDGET DINOCARD MEJORADO
class DinoCard extends StatelessWidget {
  final String imageUrl;
  final String nombre;

  const DinoCard({
    super.key, 
    required this.imageUrl, 
    required this.nombre
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900],
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: <Widget>[
          // Imagen de Internet Dinámica
          Expanded(
            child: SizedBox(
              width: double.infinity,
              child: Image.network(
                imageUrl, 
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, color: Colors.white),
              ),
            ),
          ),
          // Nombre del Dino (Opcional, para identificar la tarjeta)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(nombre, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ),
          // Botón Comprar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Comprar', style: TextStyle(color: Colors.white, fontSize: 12)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}