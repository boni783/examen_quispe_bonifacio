import 'package:flutter/material.dart';
import '../widgets/pestania_producto.dart';
import '../widgets/boton_inicio.dart';

class PantallaCatalogo extends StatefulWidget {
  @override
  _PantallaCatalogoState createState() => _PantallaCatalogoState();
}

class _PantallaCatalogoState extends State<PantallaCatalogo>
    with SingleTickerProviderStateMixin {
  late TabController controladorPestanias;

  @override
  void initState() {
    super.initState();
    controladorPestanias = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Catalogo de Productos'),
        backgroundColor: Colors.blueAccent,
        bottom: TabBar(
          controller: controladorPestanias,
          tabs: [
            Tab(text: 'Damas'),
            Tab(text: 'Caballeros'),
          ],
        ),
      ),
      body: TabBarView(
        controller: controladorPestanias,
        children: [
          PestaniaProducto(
            categoria: 'Damas',
            rutaImagen: 'assets/imagenes/dama.jpg',
            rutaTexto: 'assets/textos/damas_descripcion.txt',
          ),
          PestaniaProducto(
            categoria: 'Caballeros',
            rutaImagen: 'assets/imagenes/caballero.jpg',
            rutaTexto: 'assets/textos/caballeros_descripcion.txt',
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: BotonInicio(
          alPresionar: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    controladorPestanias.dispose();
    super.dispose();
  }
}
