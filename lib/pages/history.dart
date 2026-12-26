import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../database/database.dart';

class HistoryPage extends StatefulWidget {
  final SharedDatabase db;

  const HistoryPage({super.key, required this.db});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: FutureBuilder(
        future: widget.db.getAllConversions(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator();
          }
          if (snapshot.hasError) {
            return Text('Erreur: ${snapshot.error}');
          }

          final results = snapshot.data ?? [];

          if (results.isEmpty) {
            return const Text(
              "Vous n'avez pas encore utilisé l'outil de conversion",
            );
          }

          return ListView.builder(
            itemCount: results.length,
            itemBuilder: (context, index) {
              final conversion = results[index];

              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.currency_exchange,
                    size: 32,
                    color: Colors.blue,
                  ),
                  title: Text(
                    "${conversion.amount} ${conversion.fromCurrency} → "
                    "${conversion.result} ${conversion.toCurrency}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "Date: ${DateFormat('dd MMMM yyyy, HH:mm').format(conversion.date)}",
                    style: const TextStyle(color: Colors.black54),
                  ),
                  trailing: const Icon(Icons.more_vert),
                  isThreeLine: false,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
