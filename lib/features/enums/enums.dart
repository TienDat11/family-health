enum OTPScreenType { client, forgot, technician, collaborator }

enum FormValidation {
  empty,
  invalidPhone,
  invalidEmail,
  invalidPassword,
  invalidConfirmPassword,
  invalidReferral,
  invalidFullName,
}

enum TechnicianManagementType {
  order,
  transaction,
  review,
  complaint,
  wallet,
  statistic,
}

enum TransactionHistoryType  {
  withdraw,
  deposit,
  receive
}

enum StatusTransactionHistoryType {
  successTransaction,
  failureTransaction,
  pendingTransaction
}
