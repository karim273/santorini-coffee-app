/// Represents a submitted customer inquiry from the Contact screen.
class ContactMessage {
  final String fullName;
  final String email;
  final String phone;
  final String subject;
  final String message;
  final bool subscribeToOffers;
  final DateTime submittedAt;

  const ContactMessage({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.subject,
    required this.message,
    required this.subscribeToOffers,
    required this.submittedAt,
  });
}
