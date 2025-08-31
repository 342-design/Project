import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DocFinder')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Doctors', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: 6,
                itemBuilder: (_, i) {
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(child: Text('D\$i')),
                      title: Text('Dr. Example \$i'),
                      subtitle: const Text('Specialist'),
                      trailing: ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/appointment'), child: const Text('Book')),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
