class ChangeVoucherParams {
  final String code;
  final String userId;

  ChangeVoucherParams({
    required this.code,
    required this.userId,
  });

  Map<String, dynamic> toJson() => {
        'code': code,
        'userId': userId,
      };
}
