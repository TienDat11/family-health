class MonthComboOrderResponse {
  final int totalMoneyAllOrder;
  final int totalPromotionAmountAllOrder;
  final int totalOrders;
  final String? paymentContent;
  final List<MonthComboOrderItemResponse> listOrderCombo;

  MonthComboOrderResponse({
    required this.totalMoneyAllOrder,
    required this.totalPromotionAmountAllOrder,
    required this.totalOrders,
    required this.paymentContent,
    required this.listOrderCombo,
  });

  static int _toInt(dynamic v) {
    if (v is int) return v;
    if (v is double) return v.toInt();
    if (v is String) return int.tryParse(v) ?? 0;
    return 0;
  }

  factory MonthComboOrderResponse.fromJson(Map<String, dynamic> json) {
    final items = (json['listOrderCombo'] as List? ?? [])
        .map((e) => MonthComboOrderItemResponse.fromJson(
              (e as Map?)?.cast<String, dynamic>() ?? const {},
            ))
        .toList();

    return MonthComboOrderResponse(
      totalMoneyAllOrder: _toInt(json['totalMoneyAllOrder']),
      totalPromotionAmountAllOrder:
          _toInt(json['totalPromotionAmountAllOrder']),
      totalOrders: _toInt(json['totalOrders']),
      paymentContent: json['paymentContent'] as String?,
      listOrderCombo: items,
    );
  }

  Map<String, dynamic> toJson() => {
        'totalMoneyAllOrder': totalMoneyAllOrder,
        'totalPromotionAmountAllOrder': totalPromotionAmountAllOrder,
        'totalOrders': totalOrders,
        'paymentContent': paymentContent,
        'listOrderCombo': listOrderCombo.map((e) => e.toJson()).toList(),
      };
}

class MonthComboOrderItemResponse {
  final String id;
  final int totalMoney;
  final String? paymentContent;
  final int promotionAmount;

  MonthComboOrderItemResponse({
    required this.id,
    required this.totalMoney,
    required this.paymentContent,
    required this.promotionAmount,
  });

  static int _toInt(dynamic v) {
    if (v is int) return v;
    if (v is double) return v.toInt();
    if (v is String) return int.tryParse(v) ?? 0;
    return 0;
  }

  factory MonthComboOrderItemResponse.fromJson(Map<String, dynamic> json) {
    return MonthComboOrderItemResponse(
      id: (json['_id'] ?? json['id'] ?? '').toString(),
      totalMoney: _toInt(json['totalMoney']),
      paymentContent: json['paymentContent'] as String?,
      promotionAmount: _toInt(json['promotionAmount']),
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'totalMoney': totalMoney,
        'paymentContent': paymentContent,
        'promotionAmount': promotionAmount,
      };
}
