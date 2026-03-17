import 'package:flutter/material.dart';
import 'jeu_page.dart';
import 'apropos_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Accueil")), ),
      body: Column(
        children: [
        Expanded(child: Center(child: Text("Bienvenue sur la page d'accueil"))), 
        Expanded(
          child: Row(
            children: [
              Expanded(child: GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return JeuPage();
                  } ));
                },
                child: Container(color: Colors.blue.withValues(alpha: 0.4),child: Column(mainAxisAlignment: MainAxisAlignment.center,children: [Icon(Icons.play_arrow), Text("Jeu")],),))),
              Expanded(child: GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return AproposPage();
                  } ));
                },
                child: Container(color: Colors.green.withValues(alpha: 0.4),child: Column(mainAxisAlignment: MainAxisAlignment.center,children: [Icon(Icons.info), Text("À propos")],),)))
              ],
              
          
          ),
        ),
        Expanded(
          child: Row(
            children: [
              Expanded(child: GestureDetector(
                onTap: () {
                  print("Contactez-nous tapped");
                },
                child: Container(color: Colors.yellow.withValues(alpha: 0.4),child: Column(mainAxisAlignment: MainAxisAlignment.center,children: [Icon(Icons.support_agent), Text("Contactez-nous")],),))),
              Expanded(child: GestureDetector(
                onTap: () {
                  print("Quitter tapped");
                },
                child: Container(color: Colors.red.withValues(alpha: 0.4),  child: Column(mainAxisAlignment: MainAxisAlignment.center,children: [Icon(Icons.close), Text("Quitter")],),)))
              ],
              
          
          ),
        )
        ],
        
      ),
    );
  }
}