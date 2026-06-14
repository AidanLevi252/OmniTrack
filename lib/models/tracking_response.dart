import 'tracking_event.dart';

class TrackingResponse {
  final String trackingNumber;
  final String status;
  final List<TrackingEvent> events;

  TrackingResponse({
    required this.trackingNumber,
    required this.status,
    required this.events,
  });

  factory TrackingResponse.fromJson(Map<String, dynamic> json) {
    final tracking = json['tracking'];

    return TrackingResponse(
      trackingNumber: tracking['tracking_number'] ?? '',

      status: tracking['tag'] ?? '',

      events: (tracking['checkpoints'] as List)
          .map((e) => TrackingEvent.fromJson(e))
          .toList(),
    );
  }
}
