import 'dart:convert';

import 'package:country_flags/country_flags.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

class ExchangeRate extends StatefulWidget {
  final String base;
  const ExchangeRate({super.key, required this.base});

  @override
  State<ExchangeRate> createState() => _ExchangeRateState();
}

class ResultModel {
  final Map<String, dynamic> result1;
  final Map<String, dynamic> result2;
  ResultModel({required this.result1, required this.result2});
}

class _ExchangeRateState extends State<ExchangeRate> {
  late String baseCurrency;

  @override
  void initState() {
    super.initState();
    baseCurrency = widget.base; // Initialise avec la valeur passée
  }

  // Fonction pour changer la devise de base
  void changeBaseCurrency(String newBase) {
    setState(() {
      baseCurrency = newBase; // Met à jour la devise de base
    });
  }

  Future<Map<String, dynamic>> getLatestRate(String? base) async {
    final queryParameters = {'base': base};
    var url = Uri.https('api.frankfurter.dev', 'v1/latest', queryParameters);
    var response = await http.get(url);

    if (response.statusCode == 200) {
      final json =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return json;
    } else {
      throw Exception('Failed to load currencies');
    }
  }

  Future<Map<String, String>> getSupportedCurrency() async {
    var url = Uri.https('api.frankfurter.dev', 'v1/currencies');
    var response = await http.get(url);

    if (response.statusCode == 200) {
      final json =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      return json.cast<String, String>();
    } else {
      throw Exception('Failed to load currencies');
    }
  }

  Future<ResultModel> _newFuture() async {
    final results = await Future.wait([
      getLatestRate(baseCurrency),
      getSupportedCurrency(),
    ]);
    return ResultModel(result1: results[0], result2: results[1]);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _newFuture(),
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (asyncSnapshot.hasError) {
          return Text(
            'Error: ${asyncSnapshot.error}',
          ); // TODO : Implement connection error and switch to rate saved
        }
        return Center(
          child: RateListView(
            latestRates: asyncSnapshot.data!.result1,
            supportedCurrencies: asyncSnapshot.data!.result2,
            onBaseChanged: changeBaseCurrency, // Passe la fonction de callback
          ),
        );
      },
    );
  }
}

class RateListView extends StatefulWidget {
  final Map<String, dynamic> latestRates;
  final Map<String, dynamic> supportedCurrencies;
  final Function(String) onBaseChanged; // Callback pour notifier le changement

  const RateListView({
    super.key,
    required this.latestRates,
    required this.supportedCurrencies,
    required this.onBaseChanged,
  });

  @override
  State<RateListView> createState() => _RateListViewState();
}

class _RateListViewState extends State<RateListView> {
  final TextEditingController amountController = TextEditingController();
  String? selectedBaseDevise;

  @override
  void dispose() {
    super.dispose();
    amountController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<DropdownMenuItem<String>> currenciesDropdownMenu() {
      return widget.supportedCurrencies.entries.map<DropdownMenuItem<String>>((
        entry,
      ) {
        return DropdownMenuItem<String>(
          value: entry.key,
          child: Text(
            '${entry.key} - ${entry.value}',
            overflow: TextOverflow.ellipsis,
          ),
        );
      }).toList();
    }

    var selectedBaseDeviseKey = GlobalKey<FormState>();

    final Map<String, Map<String, String>> devises = {
      "AUD": {"symbole": "\$"},
      "BGN": {"symbole": "лв"},
      "BRL": {"symbole": "R\$"},
      "CAD": {"symbole": "\$"},
      "CHF": {"symbole": "CHF"},
      "CNY": {"symbole": "¥"},
      "CZK": {"symbole": "Kč"},
      "DKK": {"symbole": "kr"},
      "EUR": {"symbole": "€"},
      "GBP": {"symbole": "£"},
      "HKD": {"symbole": "\$"},
      "HUF": {"symbole": "Ft"},
      "IDR": {"symbole": "Rp"},
      "ILS": {"symbole": "₪"},
      "INR": {"symbole": "₹"},
      "ISK": {"symbole": "kr"},
      "JPY": {"symbole": "¥"},
      "KRW": {"symbole": "₩"},
      "MXN": {"symbole": "\$"},
      "MYR": {"symbole": "RM"},
      "NOK": {"symbole": "kr"},
      "NZD": {"symbole": "\$"},
      "PHP": {"symbole": "₱"},
      "PLN": {"symbole": "zł"},
      "RON": {"symbole": "lei"},
      "SEK": {"symbole": "kr"},
      "SGD": {"symbole": "\$"},
      "THB": {"symbole": "฿"},
      "TRY": {"symbole": "₺"},
      "USD": {"symbole": "\$"},
      "ZAR": {"symbole": "R"},
    };
    String? deviseValidator(String? value) {
      if (value == null || value.isEmpty) {
        return "Tu dois renseigner une devise";
      }
      return null;
    }

    final rates = widget.latestRates["rates"];
    return ListView.builder(
      shrinkWrap: true,
      itemCount: rates.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Card(
            child: ListTile(
              leading: kIsWeb
                  ? CountryFlag.fromCurrencyCode(
                      widget.latestRates["base"],
                      theme: const ImageTheme(shape: RoundedRectangle(6)),
                    )
                  : CountryFlag.fromCurrencyCode(
                      widget.latestRates["base"],
                      theme: const EmojiTheme(size: 60),
                    ),
              title: Text(
                "${widget.latestRates["base"]} - ${widget.supportedCurrencies[widget.latestRates["base"]]}",
              ),
              subtitle: Text(
                "${widget.latestRates["amount"]} ${devises[widget.latestRates["base"]]?["symbole"]}",
              ),
              trailing: IconButton(
                icon: Icon(Icons.mode_edit),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text('Modifier la devise de base'),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Form(
                              key: selectedBaseDeviseKey,
                              child: DropdownButtonFormField(
                                initialValue: selectedBaseDevise,
                                isExpanded: true,
                                items: currenciesDropdownMenu(),
                                validator: deviseValidator,
                                decoration: InputDecoration(
                                  labelText: 'De',
                                  border: OutlineInputBorder(),
                                  helperText: '',
                                ),
                                onChanged: (value) {
                                  setState(() {
                                    selectedBaseDevise = value!;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Annuler'),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                if (selectedBaseDeviseKey.currentState!
                                    .validate()) {
                                  widget.onBaseChanged(
                                    selectedBaseDevise!,
                                  ); // Appelle le callback

                                  Navigator.pop(context);
                                }
                              });
                            },
                            child: const Text('Enregistrer'),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
              isThreeLine: true,
            ),
          );
        } else {
          final event = rates as Map<String, dynamic>;
          final currencie = event.keys.elementAt(index - 1);
          final rate = event[currencie];

          return Card(
            child: ListTile(
              leading: kIsWeb
                  ? CountryFlag.fromCurrencyCode(
                      currencie,
                      theme: const ImageTheme(shape: RoundedRectangle(6)),
                    )
                  : CountryFlag.fromCurrencyCode(
                      currencie,
                      theme: const EmojiTheme(size: 60),
                    ),
              title: Text(
                "$currencie - ${widget.supportedCurrencies[currencie]}",
              ),
              subtitle: Text("$rate ${devises[currencie]?["symbole"]}"),
              isThreeLine: true,
            ),
          );
        }
      },
    );
  }
}
