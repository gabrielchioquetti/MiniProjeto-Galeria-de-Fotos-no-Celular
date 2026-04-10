import 'package:flutter/material.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  List<bool> favoritos = List.generate(20, (index) => false);

  final List<Map<String, dynamic>> albuns = [
    {
      'nome': 'Câmera', 
      'quantidade': 120, 
      'imagem': 'https://picsum.photos/200?1'
    },
    {
      'nome': 'WhatsApp', 
      'quantidade': 80, 
      'imagem': 'https://picsum.photos/200?2'
    },
    {
      'nome': 'Downloads', 
      'quantidade': 15, 
      'imagem': 'https://picsum.photos/200?3'
    },
    {
      'nome': 'Instagram',
      'quantidade': 60,
      'imagem': 'https://picsum.photos/200?4'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedIndex == 0
              ? 'Galeria'
              : selectedIndex == 1
                  ? 'Álbuns'
                  : 'Favoritos',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: selectedIndex == 0
          ? buildGaleria()
          : selectedIndex == 1
              ? buildAlbuns()
              : buildFavoritos(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.photo),
            label: 'Galeria',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder),
            label: 'Álbuns',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favoritos',
          ),
        ],
      ),
    );
  }

  Widget buildGaleria() {
    return GridView.builder(
      padding: EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
      ),
      itemCount: favoritos.length,
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.network(
                  'https://picsum.photos/200?random=$index',
                  fit: BoxFit.cover,
                ),
              ),

              Positioned(
                top: 2,
                right: 2,
                child: IconButton(
                  icon: Icon(
                    favoritos[index]
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: favoritos[index] ? Colors.red : Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      favoritos[index] = !favoritos[index];
                    });
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildAlbuns() {
    return GridView.builder(
      padding: EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: albuns.length,
      itemBuilder: (context, index) {
        final album = albuns[index];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  album['imagem'],
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            SizedBox(height: 5),
            Text(
              album['nome'],
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('${album['quantidade']} fotos'),
          ],
        );
      },
    );
  }

  Widget buildFavoritos() {
    final favoritosIndex =
        List.generate(favoritos.length, (i) => i)
            .where((i) => favoritos[i])
            .toList();

    if (favoritosIndex.isEmpty) {
      return Center(child: Text('Nenhuma foto favorita'));
    }

    return GridView.builder(
      padding: EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
      ),
      itemCount: favoritosIndex.length,
      itemBuilder: (context, index) {
        final i = favoritosIndex[index];

        return ClipRRect( // 👈 AQUI
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            'https://picsum.photos/200?random=$i',
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }
}