import 'package:flutter/material.dart';

class BotonInicio extends StatelessWidget {
  final VoidCallback alPresionar;

  const BotonInicio({Key? key, required this.alPresionar}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
      child: ElevatedButton(
        onPressed: alPresionar,
        child: Text('Ir a Inicio', style: TextStyle(fontSize: 18)),
        style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
      ),
    );
  }
}
