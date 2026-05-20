import 'package:flutter/material.dart';
import '../models/produs.dart';

class ProdusCard extends StatelessWidget {
  final Produs produs;
  final VoidCallback onDelete;
  final VoidCallback onToggle;

  const ProdusCard({
    super.key,
    required this.produs,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      elevation: 3,
      child: ListTile(
        // Butonul din stânga: bifează produsul ca cumpărat
        leading: IconButton(
          icon: Icon(
            produs.cumparat ? Icons.check_circle : Icons.check_circle_outline,
            color: produs.cumparat ? Colors.green : Colors.grey,
            size: 30,
          ),
          onPressed: onToggle,
        ),
        // Numele produsului (este tăiat cu o linie dacă e cumpărat)
        title: Text(
          produs.nume,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            decoration: produs.cumparat ? TextDecoration.lineThrough : null,
            color: produs.cumparat ? Colors.grey : Colors.black87,
          ),
        ),
        // Sub nume afișăm prețul în RON
        subtitle: Text(
          '${produs.pret.toStringAsFixed(2)} RON',
          style: TextStyle(
            color: produs.cumparat ? Colors.grey : Colors.blueGrey,
            fontWeight: FontWeight.bold,
          ),
        ),
        // Butonul din dreapta: șterge produsul din listă
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}