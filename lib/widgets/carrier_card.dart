import 'package:flutter/material.dart';

class CarrierCard extends StatelessWidget {
  final String title;
  final String logoPath;
  final bool selected;
  final VoidCallback onTap;

  const CarrierCard({
    super.key,
    required this.title,
    required this.logoPath,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: selected ? 5 : 1,
      color: selected ? Colors.blue.shade50 : Colors.white,
      child: ListTile(
        leading: Image.asset(logoPath, width: 40, height: 40),
        title: Text(title),
        trailing: selected
            ? const Icon(Icons.check_circle, color: Colors.blue)
            : null,
        onTap: onTap,
      ),
    );
  }
}
