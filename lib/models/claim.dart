import 'bill.dart';
import 'advance.dart';
import 'settlement.dart';
import 'claim_status.dart';

class Claim {
  final String id;
  final String patientName;
  final String patientId;
  final String insuranceProvider;
  final String policyNumber;
  final ClaimStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final List<Bill> bills;
  final List<Advance> advances;
  final List<Settlement> settlements;

  Claim({
    required this.id,
    required this.patientName,
    required this.patientId,
    required this.insuranceProvider,
    required this.policyNumber,
    required this.status,
    required this.createdAt,
    this.updatedAt,
    List<Bill>? bills,
    List<Advance>? advances,
    List<Settlement>? settlements,
  })  : bills = bills ?? [],
        advances = advances ?? [],
        settlements = settlements ?? [];

  // Calculated properties
  double get totalBillsAmount {
    return bills.fold(0.0, (sum, bill) => sum + bill.amount);
  }

  double get totalAdvancesAmount {
    return advances.fold(0.0, (sum, advance) => sum + advance.amount);
  }

  double get totalSettlementsAmount {
    return settlements.fold(0.0, (sum, settlement) => sum + settlement.amount);
  }

  double get pendingAmount {
    return totalBillsAmount - totalSettlementsAmount;
  }

  double get netAmount {
    return totalBillsAmount - totalAdvancesAmount - totalSettlementsAmount;
  }

  Claim copyWith({
    String? id,
    String? patientName,
    String? patientId,
    String? insuranceProvider,
    String? policyNumber,
    ClaimStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<Bill>? bills,
    List<Advance>? advances,
    List<Settlement>? settlements,
  }) {
    return Claim(
      id: id ?? this.id,
      patientName: patientName ?? this.patientName,
      patientId: patientId ?? this.patientId,
      insuranceProvider: insuranceProvider ?? this.insuranceProvider,
      policyNumber: policyNumber ?? this.policyNumber,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      bills: bills ?? this.bills,
      advances: advances ?? this.advances,
      settlements: settlements ?? this.settlements,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patientName': patientName,
      'patientId': patientId,
      'insuranceProvider': insuranceProvider,
      'policyNumber': policyNumber,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'bills': bills.map((b) => b.toJson()).toList(),
      'advances': advances.map((a) => a.toJson()).toList(),
      'settlements': settlements.map((s) => s.toJson()).toList(),
    };
  }

  factory Claim.fromJson(Map<String, dynamic> json) {
    return Claim(
      id: json['id'] as String,
      patientName: json['patientName'] as String,
      patientId: json['patientId'] as String,
      insuranceProvider: json['insuranceProvider'] as String,
      policyNumber: json['policyNumber'] as String,
      status: ClaimStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => ClaimStatus.draft,
      ),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
      bills: (json['bills'] as List<dynamic>?)
              ?.map((b) => Bill.fromJson(b as Map<String, dynamic>))
              .toList() ??
          [],
      advances: (json['advances'] as List<dynamic>?)
              ?.map((a) => Advance.fromJson(a as Map<String, dynamic>))
              .toList() ??
          [],
      settlements: (json['settlements'] as List<dynamic>?)
              ?.map((s) => Settlement.fromJson(s as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

