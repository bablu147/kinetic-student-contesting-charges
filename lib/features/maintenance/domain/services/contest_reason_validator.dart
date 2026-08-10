final class ContestReasonValidator {
  const ContestReasonValidator();

  static const int minimumLength = 10;

  bool isValid(String reason) => reason.trim().length >= minimumLength;
}
