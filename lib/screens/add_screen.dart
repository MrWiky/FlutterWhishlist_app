import 'package:flutter/material.dart';
import '../models/produs.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  _AddScreenState createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final TextEditingController _numeCtrl = TextEditingController();
  final TextEditingController _pretCtrl = TextEditingController(); // Controller special pentru preț

  void salveaza() {
    String nume = _numeCtrl.text.trim();
    String pretText = _pretCtrl.text.trim();

    // Validare: Numele nu poate fi gol
    if (nume.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Numele produsului nu poate fi gol!'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // Conversia din String în double. Dacă textul nu e un număr valid, punem implicit 0.0
    double pret = double.tryParse(pretText) ?? 0.0;

    // Creăm obiectul nou și îl trimitem înapoi în ecranul principal
    Produs produsNou = Produs(nume: nume, pret: pret);
    Navigator.pop(context, produsNou);
  }

  @override
  void dispose() {
    _numeCtrl.dispose();
    _pretCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adaugă în Wishlist'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Câmp pentru Nume Produs
            TextField(
              controller: _numeCtrl,
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Nume produs',
                hintText: 'Ex: Laptop, Cadou...',
                prefixIcon: const Icon(Icons.shopping_bag),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 15),
            // Câmp numeric pentru Preț
            TextField(
              controller: _pretCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true), // Deschide tastatura numerică
              decoration: InputDecoration(
                labelText: 'Preț estimat (RON)',
                hintText: 'Ex: 150.50',
                prefixIcon: const Icon(Icons.attach_money),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: salveaza,
                icon: const Icon(Icons.save),
                label: const Text('Salvează în Listă', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}