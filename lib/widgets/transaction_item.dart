import 'package:flutter/material.dart';
import '../models/transaction.dart';

class TransactionItem extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionItem({super.key, required this.transaction});

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Food':
        return Icons.fastfood;
      case 'Travel':
        return Icons.travel_explore;
      case 'Health':
        return Icons.health_and_safety;
      case 'Event':
        return Icons.event;
      case 'Income':
        return Icons.attach_money;
      default:
        return Icons.receipt_long;
    }
  }

  List<Color> _getCategoryGradient(String category) {
    switch (category) {
      case 'Food':
        return [Colors.pink.shade100, Colors.purple.shade50];
      case 'Travel':
        return [Colors.blue.shade100, Colors.blue.shade50];
      case 'Health':
        return [Colors.teal.shade100, Colors.green.shade50];
      case 'Event':
        return [Colors.orange.shade100, Colors.pink.shade50];
      case 'Income':
        return [Colors.green.shade100, Colors.white];
      default:
        return [Colors.grey.shade200, Colors.white];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _getCategoryGradient(transaction.category),
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: Colors.white.withOpacity(0.3),
          child: Icon(
            _getCategoryIcon(transaction.category),
            color: Colors.deepPurple,
            size: 26,
          ),
        ),
        title: Text(
          transaction.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          transaction.category,
          style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
        ),
        trailing: Text(
          transaction.amount,
          style: TextStyle(
            color: transaction.amount.startsWith('-')
                ? Colors.red.shade700
                : Colors.green.shade700,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}