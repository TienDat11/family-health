abstract class TechnicianRepository {
  Future<void> toggleReceiveTour({required bool isOff});
  Future<void> updateLocation({required String technicianId, required double latitude, required double longitude});
}
