import 'package:flutter/material.dart';

class AgentHome extends StatefulWidget {
  const AgentHome({super.key});

  @override
  State<AgentHome> createState() => _AgentHomeState();
}

class _AgentHomeState extends State<AgentHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: Text('BIENVENU SUR LA PAGE DES AGENTS'),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Text('BIENVENU SUR LA PAGE DES AGENTS')
            ],
          ),
        ),
      ),
    );
  }
}
