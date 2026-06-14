import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/tracking_response.dart';
import '../models/carrier.dart';

class AfterShipService {
  static const String apiKey = 'PUT_YOUR_API_KEY_HERE';

  Future<TrackingResponse> getTracking({
    required String trackingNumber,
    required Carrier carrier,
  }) async {
    final slug = carrier.slug;

    final url = Uri.parse(
      'https://api.aftership.com/tracking/2025-07/trackings/$slug/$trackingNumber',
    );

    final response = await http.get(
      url,
      headers: {
        'aftership-api-key': apiKey,
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return TrackingResponse.fromJson(data['data']);
    }

    throw Exception('Tracking not found for $slug');
  }
}
