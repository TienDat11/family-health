class PrizeEntity {
  final String name;
  final String image;
  final int quantity;
  final int codeSetting;

  PrizeEntity({required this.name, required this.image, this.quantity = 1, required this.codeSetting});
}
