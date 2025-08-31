import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AppointmentPage extends StatefulWidget {
  const AppointmentPage({super.key});
  @override State<AppointmentPage> createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _doctor = TextEditingController();
  final TextEditingController _date = TextEditingController();

  Future<void> _book() async {
    if (_name.text.isEmpty || _doctor.text.isEmpty || _date.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fill all fields')));
      return;
    }
    await FirebaseFirestore.instance.collection('appointments').add({
      'name': _name.text,
      'doctor': _doctor.text,
      'date': _date.text,
      'createdAt': FieldValue.serverTimestamp(),
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Appointment booked')));
    _name.clear(); _doctor.clear(); _date.clear();
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Appointment')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _name, decoration: const InputDecoration(labelText: 'Your name')),
            const SizedBox(height: 8),
            TextField(controller: _doctor, decoration: const InputDecoration(labelText: 'Doctor')),
            const SizedBox(height: 8),
            TextField(controller: _date, decoration: const InputDecoration(labelText: 'Date (YYYY-MM-DD)')),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _book, child: const Text('Book')),
            const SizedBox(height: 20),
            const Text('Your Appointments', style: TextStyle(fontWeight: FontWeight.bold)),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('appointments').orderBy('createdAt', descending: true).snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                  final docs = snapshot.data!.docs;
                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (_, i) {
                      final d = docs[i].data() as Map<String, dynamic>;
                      return ListTile(
                        title: Text(d['doctor'] ?? ''),
                        subtitle: Text('${d['name'] ?? ''} • ${d['date'] ?? ''}'),
                      );
                    },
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
