class Transaction{
  final String? id;
  final String title;
  final double amount;
  final String type;
  final DateTime date;

  Transaction({
    this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.date,
  });

factory Transaction.fromMap(Map<String, dynamic> map) {
  return Transaction(
    // 1. Safe ID casting
    id: map['id']?.toString(),
    // 2. Safe String casting
    title: map['title']?.toString() ?? 'No Title', 
    // 3. Safe Double casting (You already had this mostly right!)
    amount: (map['amount'] ?? 0).toDouble(),
    // 4. Safe Type casting
    type: map['type']?.toString() ?? 'expense',
    date: DateTime.parse(map['created_at'] ?? DateTime.now().toIso8601String()),
  );
}

  Map<String, dynamic> toMap(){
    return {
      'title': title,
      'amount': amount,
      'type': type
      
    };
  }

}