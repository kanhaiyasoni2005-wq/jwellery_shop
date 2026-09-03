import 'package:flutter/material.dart';
import 'package:jwellery_shop/features/bill_book/domain/transaction.dart';
import 'package:provider/provider.dart';
import 'package:jwellery_shop/features/bill_book/data/transaction_model.dart';


class KhataDetailPage extends StatefulWidget {
  final String khataId;
  final String clientName;
  final double initialBalance;

  const KhataDetailPage({
    super.key,
    required this.khataId,
    required this.clientName,
    required this.initialBalance,
  });

  @override
  State<KhataDetailPage> createState() => _KhataDetailPageState();
}

class _KhataDetailPageState extends State<KhataDetailPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<TransactionProvider>()
          .getTransactions(widget.khataId);
    });
  }

  double calculateBalance(
    List<TransactionModel> transactions,
  ) {
    double balance = widget.initialBalance;

    for (final transaction in transactions) {
      if (transaction.type == TransactionType.jama) {
        balance += transaction.amount;
      } else {
        balance -= transaction.amount;
      }
    }

    return balance;
  }

  void openTransactionSheet(TransactionType type) {
    final amountController = TextEditingController();
    final noteController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                type == TransactionType.jama
                    ? "Jama Kare"
                    : "Nikasi Kare",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Amount",
                  prefixText: "₹ ",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: noteController,
                decoration: const InputDecoration(
                  labelText: "Note",
                  hintText: "Example: Cash payment",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    if (amountController.text.isEmpty) {
                      return;
                    }

                    final amount =
                        double.tryParse(amountController.text);

                    if (amount == null || amount <= 0) {
                      return;
                    }

                    final transaction = TransactionModel(
                      khataId: widget.khataId,
                      amount: amount,
                      type: type,
                      note: noteController.text.trim(),
                      date: DateTime.now(),
                    );

                    await context
                        .read<TransactionProvider>()
                        .addTransaction(transaction);

                    if (context.mounted) {
                      Navigator.pop(context);

                      await context
                          .read<TransactionProvider>()
                          .getTransactions(widget.khataId);
                    }
                  },
                  child: Text(
                    type == TransactionType.jama
                        ? "Jama Save Kare"
                        : "Nikasi Save Kare",
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.clientName),
      ),

      body: Consumer<TransactionProvider>(
        builder: (context, provider, child) {
          final transactions = provider.data;

          final balance = calculateBalance(transactions);

          return Column(
            children: [
              // Balance Card
              Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.blue.shade50,
                ),
                child: Column(
                  children: [
                    const Text(
                      "Current Balance",
                      style: TextStyle(
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "₹ ${balance.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // Jama / Nikasi Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          openTransactionSheet(
                            TransactionType.jama,
                          );
                        },
                        icon: const Icon(Icons.add),
                        label: const Text("Jama"),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          openTransactionSheet(
                            TransactionType.nikasi,
                          );
                        },
                        icon: const Icon(Icons.remove),
                        label: const Text("Nikasi"),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              const Padding(
                padding: EdgeInsets.all(16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Transaction History",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              // Transactions
              Expanded(
                child: transactions.isEmpty
                    ? const Center(
                        child: Text(
                          "Abhi koi transaction nahi hai",
                        ),
                      )
                    : ListView.builder(
                        itemCount: transactions.length,
                        itemBuilder: (context, index) {
                          final transaction =
                              transactions[index];

                          final isJama =
                              transaction.type ==
                                  TransactionType.jama;

                          return ListTile(
                            leading: CircleAvatar(
                              child: Icon(
                                isJama
                                    ? Icons.arrow_downward
                                    : Icons.arrow_upward,
                              ),
                            ),

                            title: Text(
                              isJama ? "Jama" : "Nikasi",
                            ),

                            subtitle: Text(
                              transaction.note.isEmpty
                                  ? "No note"
                                  : transaction.note,
                            ),

                            trailing: Text(
                              "${isJama ? '+' : '-'} ₹${transaction.amount.toStringAsFixed(2)}",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: isJama
                                    ? Colors.green
                                    : Colors.red,
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}