class AvailabilityUpdateRequest {
  final bool available;

  AvailabilityUpdateRequest({
    required this.available,
  });

  Map<String, dynamic> toJson() {
    return {
      "available": available,
    };
  }
}