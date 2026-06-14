import 'package:flutter/material.dart';

class TrackingScreen extends StatelessWidget {
  final String trackingNumber;
  final String carrier;

  const TrackingScreen({
    super.key,
    required this.trackingNumber,
    required this.carrier,
  });

  @override
  Widget build(BuildContext context) {
    final events = [
      "Label Created",
      "Accepted",
      "In Transit",
      "Out For Delivery",
      "Delivered",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Package Status")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              trackingNumber,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            Text(carrier),

            const SizedBox(height: 25),

            Expanded(
              child: ListView.builder(
                itemCount: events.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(
                      Icons.circle,
                      color: Colors.blue,
                      size: 14,
                    ),
                    title: Text(events[index]),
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
