class ContactMailRequest {
  final String email;
  final String name;
  final String sendToEmail;
  final String enquiry;

  ContactMailRequest({
    required this.email,
    required this.name,
    required this.sendToEmail,
    required this.enquiry,
  });

  Map<String, dynamic> toJson() => {
    'email': email,
    'name': name,
    'sendto_email': sendToEmail,
    'enquiry': enquiry,
  };

  @override
  String toString() {
    return 'ContactMailRequest{email: $email, name: $name, sendToEmail: $sendToEmail, enquiry: $enquiry}';
  }
}

