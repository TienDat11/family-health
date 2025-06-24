enum FavouriteType {
  technician('luuKtv'),
  comboPackage('luuCombo'),
  singlePackage('luuGoiLe');

  const FavouriteType(this.label);
  final String label;
}

extension FavouriteTypeX on FavouriteType {
  String toJson() => label;

  static FavouriteType fromJson(String? value) =>
      FavouriteType.values.firstWhere(
        (e) => e.label == value,
      );
}
