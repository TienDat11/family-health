enum UserType {
  client("client"),
  technician("technician"),
  collaborator("collaborator");

  const UserType(this.value);

  final String value;

  // Method to parse a string into an OrderStatus
  static UserType fromValue(String value) {
    return UserType.values.firstWhere(
      (status) => status.value == value,
      orElse: () => UserType.client,
    );
  }
}

enum Gender { male, female, other }

  class GenderModel {
  String data;
  String display;

  GenderModel({required this.data, required this.display});
}