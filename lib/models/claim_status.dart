enum ClaimStatus {
  draft,
  submitted,
  approved,
  rejected,
  partiallySettled;

  String get displayName {
    switch (this) {
      case ClaimStatus.draft:
        return 'Draft';
      case ClaimStatus.submitted:
        return 'Submitted';
      case ClaimStatus.approved:
        return 'Approved';
      case ClaimStatus.rejected:
        return 'Rejected';
      case ClaimStatus.partiallySettled:
        return 'Partially Settled';
    }
  }

  String get colorHex {
    switch (this) {
      case ClaimStatus.draft:
        return '#9E9E9E'; // Grey
      case ClaimStatus.submitted:
        return '#2196F3'; // Blue
      case ClaimStatus.approved:
        return '#4CAF50'; // Green
      case ClaimStatus.rejected:
        return '#F44336'; // Red
      case ClaimStatus.partiallySettled:
        return '#FF9800'; // Orange
    }
  }
}

