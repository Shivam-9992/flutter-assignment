class Bill {
  final String id;
  final String claimId;
  final String description;
  final double amount;
  final DateTime date;
  final String? notes;

  Bill({
    required this.id,
    required this.claimId,
    required this.description,
    required this.amount,
    required this.date,
    this.notes,
  });

  Bill copyWith({
    String? id,
    String? claimId,
    String? description,
    double? amount,
    DateTime? date,
    String? notes,
  }) {
    return Bill(
      id: id ?? this.id,
      claimId: claimId ?? this.claimId,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'claimId': claimId,
      'description': description,
      'amount': amount,
      'date': date.toIso8601String(),
      'notes': notes,
    };
  }

  factory Bill.fromJson(Map<String, dynamic> json) {
    return Bill(
      id: json['id'] as String,
      claimId: json['claimId'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      notes: json['notes'] as String?,
    );
  }
}

