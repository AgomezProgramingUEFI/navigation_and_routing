import 'package:flutter/material.dart';

import 'product_page.dart';
import 'second_page.dart';
import 'user_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _nameController = TextEditingController();
  final List<String> users = ['Ana', 'Carlos', 'María', 'Javier', 'Sofía'];

  void _showDrawerSelection(String option) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Seleccionaste: $option'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _goToSecondPage() {
    final String name = _nameController.text.trim();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            SecondPage(userName: name.isEmpty ? 'Invitado' : name),
      ),
    );
  }

  void _goToProductPage(String id) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProductPage(productId: id)),
    );
  }

  void _goToUserDetail(String userName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => UserDetailPage(userName: userName),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HomePage')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Text(
                'Menú',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Inicio'),
              onTap: () => _showDrawerSelection('Inicio'),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Perfil'),
              onTap: () => _showDrawerSelection('Perfil'),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Configuración'),
              onTap: () => _showDrawerSelection('Configuración'),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Taller de Navegación y Routing',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                hintText: 'Escribe tu nombre aquí',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _goToSecondPage,
                    child: const Text('Ir a SecondPage'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _goToProductPage('123'),
                    child: const Text('Abrir Producto 123'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Lista de usuarios',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                itemCount: users.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) {
                  final user = users[index];
                  return ListTile(
                    title: Text(user),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () => _goToUserDetail(user),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
