class Settlement {
  final String id;
  final String claimId;
  final double amount;
  final DateTime date;
  final String? notes;

  Settlement({
    required this.id,
    required this.claimId,
    required this.amount,
    required this.date,
    this.notes,
  });

  Settlement copyWith({
    String? id,
    String? claimId,
    double? amount,
    DateTime? date,
    String? notes,
  }) {
    return Settlement(
      id: id ?? this.id,
      claimId: claimId ?? this.claimId,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'claimId': claimId,
      'amount': amount,
      'date': date.toIso8601String(),
      'notes': notes,
    };
  }

  factory Settlement.fromJson(Map<String, dynamic> json) {
    return Settlement(
      id: json['id'] as String,
      claimId: json['claimId'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      notes: json['notes'] as String?,
    );
  }
}

