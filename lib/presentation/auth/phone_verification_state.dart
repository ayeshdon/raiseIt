// dart
enum PhoneVerificationStatus {
  initial,
  sendingCode,
  codeSent,
  verifying,
  success,
  failure,
}

class PhoneVerificationState {
  final PhoneVerificationStatus status;
  final String? verificationId;
  final String? phoneNumber;
  final String? errorMessage;

  const PhoneVerificationState({
    this.status = PhoneVerificationStatus.initial,
    this.verificationId,
    this.phoneNumber,
    this.errorMessage,
  });

  PhoneVerificationState copyWith({
    PhoneVerificationStatus? status,
    String? verificationId,
    String? phoneNumber,
    String? errorMessage,
  }) {
    return PhoneVerificationState(
      status: status ?? this.status,
      verificationId: verificationId ?? this.verificationId,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      errorMessage: errorMessage,
    );
  }
}