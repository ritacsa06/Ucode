import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent, // Transparente para ver a imagem
      elevation: 0, // Remove a sombra
      title: Text('language', style: TextStyle(fontWeight: FontWeight.bold)),
      centerTitle: true,
      actions: [IconButton(onPressed: () {}, icon: Icon(Icons.person_outline))],
      // Um leve gradiente só para os ícones brancos não sumirem no fundo
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black.withValues(alpha: 0.5), Colors.transparent],
          ),
        ),
      ),
    );
  }
}
