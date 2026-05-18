class Expense {
  final int? id;
  final double amount;
  final String sender;
  final String body;
  final DateTime createdAt;

  Expense({
    this.id,
    required this.amount,
    required this.sender,
    required this.body,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'amount': amount,
        'sender': sender,
        'body': body,
        'created_at': createdAt.toIso8601String(),
      };

  factory Expense.fromMap(Map<String, dynamic> m) => Expense(
        id: m['id'] as int?,
        amount: (m['amount'] as num).toDouble(),
        sender: m['sender'] as String? ?? 'Unknown',
        body: m['body'] as String? ?? '',
        createdAt: DateTime.parse(m['created_at'] as String),
      );
}
