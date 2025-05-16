class CreateComplainParams {
  final String? orderId;
  final String clientId;
  final String reason;
  final String? transactionId;
  final String issue;
  final String type;
  final String description;

  CreateComplainParams({
    this.orderId,
    required this.clientId,
    required this.reason,
    this.transactionId,
    required this.issue,
    required this.type,
    required this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      "orderId": orderId,
      "clientId": clientId,
      "reason": reason,
      "transactionId": transactionId,
      "issue": "Chất lượng dịch vụ",
      "type": type,
      "description": description
    };
  }
}
