import 'package:flutter/material.dart';
import '../models/produs.dart';
import '../widgets/produs_card.dart';
import 'add_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Lista inițială cu un produs de exemplu
  List<Produs> produse = [
    Produs(nume: 'Exemplu Produs', pret: 150.0),
  ];

  // Deschide ecranul de adăugare și așteaptă produsul nou (cu await)
  void deschideAdaugare() async {
    final Produs? produsNou = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddScreen()),
    );

    // Dacă utilizatorul a salvat un produs, îl adăugăm în listă
    if (produsNou != null) {
      setState(() {
        produse.add(produsNou);
      });

      // Feedback vizual (SnackBar) pentru adăugare
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Produs adăugat cu succes!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  // Șterge un produs din listă pe baza indexului
  void stergeProdus(int index) {
    String numeSters = produse[index].nume;
    setState(() {
      produse.removeAt(index);
    });

    // Feedback vizual (SnackBar) pentru ștergere
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Produs șters: $numeSters'),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Schimbă statusul (cumpărat / necumpărat)
  void toggleCumparat(int index) {
    setState(() {
      produse[index].cumparat = !produse[index].cumparat;
    });
  }

  // Getter pentru calculul totalului produselor rămase de cumpărat
  double get totalRamas {
    double suma = 0;
    for (var produs in produse) {
      if (!produs.cumparat) {
        suma += produs.pret;
      }
    }
    return suma;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wishlist-ul Meu'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Secțiunea de sus: Calculatorul de Buget (Total Rămas)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue.shade200, width: 1.5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total de cheltuit:',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueGrey),
                ),
                Text(
                  '${totalRamas.toStringAsFixed(2)} RON',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue),
                ),
              ],
            ),
          ),

          // Corpul principal: Lista sau Mesajul de listă goală
          Expanded(
            child: produse.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 15),
                  Text(
                    'Wishlist-ul tău este gol',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600], fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Apasă pe butonul de jos pentru a adăuga produse',
                    style: TextStyle(fontSize: 13, color: Colors.grey[400]),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: produse.length,
              itemBuilder: (context, index) {
                return ProdusCard(
                  produs: produse[index],
                  onDelete: () => stergeProdus(index),
                  onToggle: () => toggleCumparat(index),
                );
              },
            ),
          ),
        ],
      ),
      // Butonul plutitor pentru deschiderea ecranului de adăugare
      floatingActionButton: FloatingActionButton.extended(
        onPressed: deschideAdaugare,
        icon: const Icon(Icons.add_shopping_cart),
        label: const Text('Produs Nou'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
    );
  }
}