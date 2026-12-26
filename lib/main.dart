import 'package:currency_converter_app/pages/converter.dart';
import 'package:currency_converter_app/pages/exchange_rate.dart';
import 'package:currency_converter_app/pages/history.dart';
import 'package:material_ui/material_ui.dart';

import 'database/database.dart';
import 'database/connection/shared.dart'; // Import conditionnel

late SharedDatabase database;

void main() async {
  database = constructDb();
  runApp(MyApp(db: database));
}

class MyApp extends StatefulWidget {
  final SharedDatabase db;

  const MyApp({super.key, required this.db});

  
  

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 1;


  setCurrentIndex(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Convertisseur 💱',
      theme: ThemeData.light(),
      home: Scaffold(
        body: [
          ExchangeRate(base: "EUR"),
          Converter(db: widget.db),
          HistoryPage(db:widget.db),
        ][_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          type: BottomNavigationBarType.fixed,
          onTap: (index) => setCurrentIndex(index),
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.black,

          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart),
              label: 'Taux de change',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.currency_exchange),
              label: 'Convertir',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: 'Historique',
            ),
          ],
        ),
      ),
    );
  }
}
