class TrackingEvent {
  final String message;
  final DateTime time;

  TrackingEvent({required this.message, required this.time});

  factory TrackingEvent.fromJson(Map<String, dynamic> json) {
    return TrackingEvent(
      message: json['message'] ?? '',
      time: DateTime.parse(json['checkpoint_time']),
    );
  }
}
