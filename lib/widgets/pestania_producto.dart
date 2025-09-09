import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PestaniaProducto extends StatefulWidget {
  final String categoria;
  final String rutaImagen;
  final String rutaTexto;

  const PestaniaProducto({
    Key? key,
    required this.categoria,
    required this.rutaImagen,
    required this.rutaTexto,
  }) : super(key: key);

  @override
  _PestaniaProductoState createState() => _PestaniaProductoState();
}

class _PestaniaProductoState extends State<PestaniaProducto> {
  String descripcion = '';
  bool mostrarDescripcion = false;

  @override
  void initState() {
    super.initState();
    _cargarDescripcion();
  }

  Future<void> _cargarDescripcion() async {
    try {
      final texto = await rootBundle.loadString(widget.rutaTexto);
      setState(() {
        descripcion = texto;
      });
    } catch (e) {
      setState(() {
        descripcion = 'Descripcion no disponible. Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text(
            'Producto para ${widget.categoria}',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Expanded(
            child: Row(
              children: [
                // Columna de imagen y boton
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        height: 250,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 5,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            widget.rutaImagen,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.image_not_supported,
                                    size: 60,
                                    color: Colors.grey[400],
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    'Imagen no encontrada\n${widget.rutaImagen}',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            mostrarDescripcion = !mostrarDescripcion;
                          });
                        },
                        child: Text(
                          mostrarDescripcion
                              ? 'Ocultar Descripcion'
                              : 'Mostrar Descripcion',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          backgroundColor: Colors.blueAccent,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 20),
                // Columna de descripcion
                Expanded(
                  child: AnimatedSwitcher(
                    duration: Duration(milliseconds: 300),
                    child: mostrarDescripcion
                        ? Container(
                            key: ValueKey('descripcion-visible'),
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.grey[50],
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: Colors.blueAccent,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 5,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Descripcion:',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blueAccent,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Expanded(
                                  child: SingleChildScrollView(
                                    child: Text(
                                      descripcion.isEmpty
                                          ? 'Cargando descripcion...'
                                          : descripcion,
                                      style: TextStyle(
                                        fontSize: 16,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : Container(
                            key: ValueKey('descripcion-oculta'),
                            child: Center(
                              child: Text(
                                'Presiona "Mostrar Descripcion"\npara ver los detalles',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                          ),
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
