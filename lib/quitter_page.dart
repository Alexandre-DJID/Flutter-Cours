import 'package:flutter/material.dart';

class QuitterPage extends StatelessWidget {
  const QuitterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.teal.withValues(alpha: 0.4),
        child: Center(
          child: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.close, size: 50, color: Colors.white),),
        ),
      ),
    );
  }
}