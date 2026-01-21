import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:fproj/transactions.dart';


class TransactionDatabase {
  //database -> transactions
  final database = Supabase.instance.client.from('transactions');

//CREATE Transaction
  Future createTransaction(Transaction newTransaction) async {
    try{
      final userId = Supabase.instance.client.auth.currentUser?.id;

    if (userId == null) {
      print("Error: No user logged in!");
      return;
    }

    await database.insert({
      'title': newTransaction.title,
      'amount': newTransaction.amount,
      'type': newTransaction.type,
      'user_id': userId, 
    });
    
    print("Success!");
    }catch(e){
      print("DATABASE ERROR: $e");
    }
  }

//READ Transaction
final stream = Supabase.instance.client.from('transactions').stream(primaryKey: ['id']
).map((data)=> data.map((transactionMap)=> Transaction.fromMap(transactionMap)).toList());

//Update
Future updateTransaction(Transaction transaction) async {
  await Supabase.instance.client
      .from('transactions')
      .update({
        'title': transaction.title,
        'amount': transaction.amount,
        'type': transaction.type,
      })
      .eq('id', transaction.id!); // This uses the UUID string to find the row
}

//Delete
Future deleteTransaction(Transaction transaction) async{
  await database.delete().eq('id', transaction.id!);
}
}