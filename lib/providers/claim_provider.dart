import 'package:flutter/foundation.dart';
import '../models/claim.dart';
import '../models/bill.dart';
import '../models/advance.dart';
import '../models/settlement.dart';
import '../models/claim_status.dart';
import 'package:uuid/uuid.dart';

class ClaimProvider with ChangeNotifier {
  final List<Claim> _claims = [];
  final _uuid = const Uuid();

  List<Claim> get claims => List.unmodifiable(_claims);

  // Get claim by ID
  Claim? getClaimById(String id) {
    try {
      return _claims.firstWhere((claim) => claim.id == id);
    } catch (e) {
      return null;
    }
  }

  // Create a new claim
  void createClaim({
    required String patientName,
    required String patientId,
    required String insuranceProvider,
    required String policyNumber,
  }) {
    final claim = Claim(
      id: _uuid.v4(),
      patientName: patientName,
      patientId: patientId,
      insuranceProvider: insuranceProvider,
      policyNumber: policyNumber,
      status: ClaimStatus.draft,
      createdAt: DateTime.now(),
    );
    _claims.add(claim);
    notifyListeners();
  }

  // Update claim
  void updateClaim(Claim claim) {
    final index = _claims.indexWhere((c) => c.id == claim.id);
    if (index != -1) {
      _claims[index] = claim.copyWith(updatedAt: DateTime.now());
      notifyListeners();
    }
  }

  // Delete claim
  void deleteClaim(String id) {
    _claims.removeWhere((claim) => claim.id == id);
    notifyListeners();
  }

  // Update claim status
  void updateClaimStatus(String claimId, ClaimStatus newStatus) {
    final claim = getClaimById(claimId);
    if (claim != null) {
      // Validate status transitions
      if (_isValidStatusTransition(claim.status, newStatus)) {
        updateClaim(claim.copyWith(
          status: newStatus,
          updatedAt: DateTime.now(),
        ));
      }
    }
  }

  // Validate status transitions
  bool _isValidStatusTransition(ClaimStatus current, ClaimStatus next) {
    switch (current) {
      case ClaimStatus.draft:
        return next == ClaimStatus.submitted;
      case ClaimStatus.submitted:
        return next == ClaimStatus.approved ||
            next == ClaimStatus.rejected ||
            next == ClaimStatus.draft;
      case ClaimStatus.approved:
        return next == ClaimStatus.partiallySettled ||
            next == ClaimStatus.rejected;
      case ClaimStatus.rejected:
        return next == ClaimStatus.draft || next == ClaimStatus.submitted;
      case ClaimStatus.partiallySettled:
        return next == ClaimStatus.approved;
    }
  }

  // Add bill to claim
  void addBill({
    required String claimId,
    required String description,
    required double amount,
    required DateTime date,
    String? notes,
  }) {
    final claim = getClaimById(claimId);
    if (claim != null) {
      final bill = Bill(
        id: _uuid.v4(),
        claimId: claimId,
        description: description,
        amount: amount,
        date: date,
        notes: notes,
      );
      final updatedBills = [...claim.bills, bill];
      updateClaim(claim.copyWith(bills: updatedBills));
    }
  }

  // Update bill
  void updateBill(String claimId, Bill bill) {
    final claim = getClaimById(claimId);
    if (claim != null) {
      final updatedBills = claim.bills.map((b) {
        return b.id == bill.id ? bill : b;
      }).toList();
      updateClaim(claim.copyWith(bills: updatedBills));
    }
  }

  // Delete bill
  void deleteBill(String claimId, String billId) {
    final claim = getClaimById(claimId);
    if (claim != null) {
      final updatedBills = claim.bills.where((b) => b.id != billId).toList();
      updateClaim(claim.copyWith(bills: updatedBills));
    }
  }

  // Add advance to claim
  void addAdvance({
    required String claimId,
    required double amount,
    required DateTime date,
    String? notes,
  }) {
    final claim = getClaimById(claimId);
    if (claim != null) {
      final advance = Advance(
        id: _uuid.v4(),
        claimId: claimId,
        amount: amount,
        date: date,
        notes: notes,
      );
      final updatedAdvances = [...claim.advances, advance];
      updateClaim(claim.copyWith(advances: updatedAdvances));
    }
  }

  // Delete advance
  void deleteAdvance(String claimId, String advanceId) {
    final claim = getClaimById(claimId);
    if (claim != null) {
      final updatedAdvances =
          claim.advances.where((a) => a.id != advanceId).toList();
      updateClaim(claim.copyWith(advances: updatedAdvances));
    }
  }

  // Add settlement to claim
  void addSettlement({
    required String claimId,
    required double amount,
    required DateTime date,
    String? notes,
  }) {
    final claim = getClaimById(claimId);
    if (claim != null) {
      final settlement = Settlement(
        id: _uuid.v4(),
        claimId: claimId,
        amount: amount,
        date: date,
        notes: notes,
      );
      final updatedSettlements = [...claim.settlements, settlement];
      
      // Auto-update status to partially settled if settlement < total bills
      ClaimStatus newStatus = claim.status;
      final totalAfterSettlement = claim.totalSettlementsAmount + amount;
      if (totalAfterSettlement > 0 &&
          totalAfterSettlement < claim.totalBillsAmount) {
        newStatus = ClaimStatus.partiallySettled;
      } else if (totalAfterSettlement >= claim.totalBillsAmount) {
        // Fully settled - could be approved or keep current status
        if (claim.status == ClaimStatus.approved ||
            claim.status == ClaimStatus.partiallySettled) {
          newStatus = ClaimStatus.approved; // Fully settled
        }
      }
      
      updateClaim(claim.copyWith(
        settlements: updatedSettlements,
        status: newStatus,
      ));
    }
  }

  // Delete settlement
  void deleteSettlement(String claimId, String settlementId) {
    final claim = getClaimById(claimId);
    if (claim != null) {
      final updatedSettlements =
          claim.settlements.where((s) => s.id != settlementId).toList();
      updateClaim(claim.copyWith(settlements: updatedSettlements));
    }
  }

  // Initialize with sample data for demonstration
  void initializeSampleData() {
    if (_claims.isEmpty) {
      createClaim(
        patientName: 'John Doe',
        patientId: 'PAT001',
        insuranceProvider: 'Health Insurance Co.',
        policyNumber: 'POL123456',
      );
      
      final claimId = _claims.first.id;
      addBill(
        claimId: claimId,
        description: 'Hospitalization Charges',
        amount: 50000.0,
        date: DateTime.now().subtract(const Duration(days: 5)),
      );
      addBill(
        claimId: claimId,
        description: 'Medication',
        amount: 15000.0,
        date: DateTime.now().subtract(const Duration(days: 4)),
      );
      addAdvance(
        claimId: claimId,
        amount: 10000.0,
        date: DateTime.now().subtract(const Duration(days: 3)),
      );
    }
  }
}

