enum UserBankType {
  card("creditCard"),
  bank("bank"),
  wallet("wallet");

  const UserBankType(this.value);

  final String value;
}

class UserBankEntity {
  final String id;
  final String name;
  final UserBankType type;
  final bool isDefault;
  final String bank;

  UserBankEntity({
    required this.id,
    required this.name,
    required this.type,
    required this.isDefault,
    required this.bank,
  });
}
