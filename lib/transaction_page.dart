import 'package:flutter/material.dart';
import 'package:fproj/auth/auth_service.dart';
//import 'package:fproj/profile_page.dart';
import 'package:fproj/transaction_database.dart';
import 'package:fproj/transactions.dart';
import 'package:google_fonts/google_fonts.dart';

class TransactionPage extends StatefulWidget{
  const TransactionPage({super.key});
  
  @override
  State<StatefulWidget> createState() => _TransactionPageState();

}

class _TransactionPageState extends State<TransactionPage>{

  //database
  final transactionDatabase = TransactionDatabase();
  String selectedType = 'expense';

  //text controllers for the user to type in
  final transactionController = TextEditingController();
  final titleController = TextEditingController();
  final amountController = TextEditingController();

  //user wants to add a transaction
  void addNewTransaction(){
    // Inside addNewTransaction()
    titleController.clear();
    amountController.clear();
    selectedType = 'expense';
showDialog(
  context: context,
  builder: (context) => StatefulBuilder( 
    builder: (context, setDialogState) => AlertDialog(
      title: const Text("New Transaction"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: titleController, decoration: const InputDecoration(hintText: "Title")),
          TextField(controller: amountController, decoration: const InputDecoration(hintText: "Amount"), keyboardType: TextInputType.number),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Expense"),
              Switch(
                value: selectedType == 'income',
                onChanged: (value) {
                  setDialogState(() {
                    selectedType = value ? 'income' : 'expense';
                  });
                },
              ),
              const Text("Income"),
            ],
          ),
          // TextField(controller: titleController, decoration: const InputDecoration(hintText: "Title")),
          // TextField(controller: amountController, decoration: const InputDecoration(hintText: "Amount"), keyboardType: TextInputType.number),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
        TextButton(
          onPressed: () async {
            final newTransaction = Transaction(
              title: titleController.text, 
              amount: double.tryParse(amountController.text) ?? 0.0, 
              type: selectedType, 
              date: DateTime.now()
            );
            await transactionDatabase.createTransaction(newTransaction);
            Navigator.pop(context);
          }, 
          child: const Text("Save")
        ),
      ],
    ),
  ),
);
  }

  //update a transaction
  void updateTransaction(Transaction transaction) {
  titleController.text = transaction.title;
  amountController.text = transaction.amount.toString();
  
  selectedType = transaction.type;

  showDialog(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setDialogState) => AlertDialog(
        title: const Text("Edit Transaction"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(hintText: "Title")),
            TextField(controller: amountController, decoration: const InputDecoration(hintText: "Amount"), keyboardType: TextInputType.number),
            
            const SizedBox(height: 15), 
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Expense"),
                Switch(
                  value: selectedType == 'income',
                  onChanged: (value) {
                    setDialogState(() {
                      selectedType = value ? 'income' : 'expense';
                    });
                  },
                ),
                const Text("Income"),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () async {
              final updatedTransaction = Transaction(
                id: transaction.id,
                title: titleController.text, 
                amount: double.tryParse(amountController.text) ?? 0.0, 
                type: selectedType, 
                date: DateTime.now()
              );
              await transactionDatabase.updateTransaction(updatedTransaction);
              
              if (mounted) {
                Navigator.pop(context);
                titleController.clear();
                amountController.clear();
              }
            }, 
            child: const Text("Save")
          ),
        ],
      ),
    ),
  );
}
  //delete a transaction
  void deleteTransaction(Transaction transaction){
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: const Text("Delete Transaction?"),
        content: Text("Are you sure you want to delete? '${transaction.title}'?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), 
          child: const Text("Cancel")
          ),
          TextButton(onPressed: ()async{
            await transactionDatabase.deleteTransaction(transaction);
            if(mounted){
              Navigator.pop(context);
            }
          }, 
          child: const Text("Delete", style: TextStyle(color: Colors.red),)
          )
        ],
      ),
    );
  }
  //sign out 
  final authService = AuthService();
  void logOut() async{
    await authService.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: const Color.fromARGB(255, 82, 110, 83),
      appBar: AppBar(
        title:  Text("Ledgerly", style: GoogleFonts.dmSerifDisplay()),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: logOut, 
            child: Text("log out",  style: GoogleFonts.dmSerifDisplay(color: Colors.black),),)
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 109, 145, 110),
        foregroundColor: Colors.white,
        onPressed: addNewTransaction,
        child: const Icon(Icons.add),
        ),
      body: StreamBuilder(
        //listens to the stream
        stream: transactionDatabase.stream, 
        builder: (context, snapshot){
          //loading
          if(snapshot.hasError){
            print("STREAM ERROR: ${snapshot.error}");
            return Center(child: Text("Error: ${snapshot.error}"),);
          }
          if(snapshot.connectionState == ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator(),);
          }
          if(!snapshot.hasData || snapshot.data!.isEmpty){
            return const Center(child: Text("No transaction found."),);
          }
          //loaded
          final transactions = snapshot.data!;

          double totalBalance = 0;
          for (var t in transactions){
            if(t.type == 'income'){
              totalBalance += t.amount;
            }
            else{
              totalBalance -=t.amount;
            }
          }

          return Column(
            children: [
              
              Card(
                margin: const EdgeInsets.all(16),
                color: const Color.fromARGB(255, 102, 136, 103),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(50),
                  child: Column(
                    children: [
                       
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Total Balance", style: GoogleFonts.dmSerifDisplay(color: Colors.white, fontSize: 20), 
                          ),
                          Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Image.asset("assets/savings.png", scale: 8,),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5,),
                      Row(
                        children: [
                          Text(
                            "\$${totalBalance.toStringAsFixed(2)}",
                          style: TextStyle(color: const Color.fromARGB(255, 241, 238, 238), fontSize: 30),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),

              Row(
                children: [
                  SizedBox(width: 50,),
                  Text("Recent Transactions", style: GoogleFonts.dmSerifDisplay(fontWeight: FontWeight.normal, fontSize: 30),),
                ],
              ),
              Expanded(
                child: Padding(
                  
                  padding: const EdgeInsets.all(40),
                  child: ListView.builder(
                    
                    itemCount: transactions.length,
                    itemBuilder: (context, index){
                      final transaction = transactions[index];
                      return Card(
                        color: const Color.fromARGB(255, 213, 210, 210),
                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 10,
                            foregroundColor: Colors.white,
                            backgroundColor: transaction.type == 'income'? const Color.fromARGB(255, 70, 141, 72): const Color.fromARGB(255, 180, 79, 72),
                            child: Icon(
                              transaction.type == 'income'? Icons.arrow_upward : Icons.arrow_downward,
                              size: 15,
                            ),
                          ),
                          title: Text(transaction.title),
                          subtitle: Text("\$${transaction.amount.toStringAsFixed(2)}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(onPressed: () => updateTransaction(transaction), icon: Icon(Icons.edit)
                              ),
                              IconButton(onPressed: () => deleteTransaction(transaction), icon: Icon(Icons.delete))
                            ],
                          ),
                        ),
                      );
                    }
                    ),
                )
                )
            ],
          );
        }
        ),
    );
  }
}