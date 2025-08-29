class TechnicianToggleReceiveTourRequest {
  final bool isTechnicianOff;
  TechnicianToggleReceiveTourRequest({required this.isTechnicianOff});

  Map<String, dynamic> toJson() {
    return {'isTechnicianOff': isTechnicianOff};
  }
}
