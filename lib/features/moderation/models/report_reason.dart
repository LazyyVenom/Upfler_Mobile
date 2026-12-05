enum ReportReason {
  spam('SPAM', 'Spam'),
  harassment('HARASSMENT', 'Harassment or bullying'),
  hate('HATE', 'Hate speech'),
  sexual('SEXUAL', 'Sexual content'),
  violence('VIOLENCE', 'Violence or threats'),
  selfHarm('SELF_HARM', 'Self-harm'),
  other('OTHER', 'Something else');

  const ReportReason(this.wire, this.label);

  final String wire;
  final String label;
}

const reportDetailsMaxLength = 500;
