import 'package:flutter/material.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: Text('BIENVENU SUR LA PAGE DES ADMINS'),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Text('BIENVENU SUR LA PAGE DES ADMINS')
            ],
          ),
        ),
      ),
    );
  }
}
