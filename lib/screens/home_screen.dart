import 'package:flutter/material.dart';

import '../services/aftership_service.dart';
import '../models/tracking_response.dart';
import '../models/carrier.dart';
import '../widgets/carrier_card.dart';
import 'tracking_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController trackingController = TextEditingController();

  final AfterShipService service = AfterShipService();

  bool isLoading = false;

  Carrier selectedCarrier = Carrier.usps;

  Future<void> submit() async {
    final trackingNumber = trackingController.text.trim();

    if (trackingNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a tracking number')),
      );
      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      final tracking = await service.getTracking(
        trackingNumber: trackingNumber,
        carrier: selectedCarrier,
      );

      setState(() {
        isLoading = false;
      });

      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TrackingScreen(
            trackingNumber: tracking.trackingNumber,
            carrier: selectedCarrier.displayName,
          ),
        ),
      );
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tracking number not found')),
      );
    }
  }

  @override
  void dispose() {
    trackingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final carrierName = selectedCarrier.displayName;

    return Scaffold(
      appBar: AppBar(title: const Text("OmniTrack")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            const SizedBox(height: 10),

            const Text(
              "Select Carrier",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            CarrierCard(
              title: "FedEx",
              logoPath: "assets/fedex.png",
              selected: selectedCarrier == Carrier.fedex,
              onTap: () {
                setState(() {
                  selectedCarrier = Carrier.fedex;
                });
              },
            ),

            CarrierCard(
              title: "UPS",
              logoPath: "assets/ups.png",
              selected: selectedCarrier == Carrier.ups,
              onTap: () {
                setState(() {
                  selectedCarrier = Carrier.ups;
                });
              },
            ),

            CarrierCard(
              title: "USPS",
              logoPath: "assets/usps.png",
              selected: selectedCarrier == Carrier.usps,
              onTap: () {
                setState(() {
                  selectedCarrier = Carrier.usps;
                });
              },
            ),

            const SizedBox(height: 25),

            TextField(
              controller: trackingController,
              decoration: InputDecoration(
                labelText: "Tracking Number",
                hintText: "Enter $carrierName Tracking Number",
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.local_shipping),
              ),
            ),

            const SizedBox(height: 30),

            isLoading
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton(
                    onPressed: submit,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Text(
                        "Track Package",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),

            const Spacer(),

            Center(
              child: Text(
                "$carrierName Tracking Enabled",
                style: const TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
