import 'package:flutter/material.dart';

// ---------- IncomeModel ----------
class IncomeModel {
  String income_name;
  String income_date;
  String amount;

  IncomeModel(this.income_name, this.income_date, this.amount);
}

// ---------- Transactions Widget ----------
class Transactions extends StatefulWidget {
  const Transactions({super.key});

  @override
  State<Transactions> createState() => TransactionsState();
}

class TransactionsState extends State<Transactions> {
  final List<IncomeModel> incomes = [
    IncomeModel("Salary", "04/03", "877"),
    IncomeModel("Freelance", "05/03", "500"),
    IncomeModel("Bonus", "06/03", "120"),
  ];

  void addIncome(IncomeModel income) {
    setState(() {
      incomes.add(income);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: incomes.length,
      itemBuilder: (context, index) {
        final income = incomes[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            title: Text(income.income_name),
            subtitle: Text(income.income_date),
            trailing: Text(income.amount),
          ),
        );
      },
    );
  }
}
