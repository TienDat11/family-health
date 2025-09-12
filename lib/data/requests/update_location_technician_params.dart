class UpdateLocationTechnicianParams {
  final String technicianId;
  final double latitude;
  final double longitude;

  UpdateLocationTechnicianParams({
    required this.technicianId,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() => {
        'technicianId': technicianId,
        'latitude': latitude,
        'longitude': longitude,
      };
}
