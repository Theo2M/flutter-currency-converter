import 'dart:convert';

import 'package:currency_converter_app/database/database.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

class Converter extends StatefulWidget {
  final SharedDatabase db;

  const Converter({super.key, required SharedDatabase this.db});

  @override
  State<Converter> createState() => _ConverterState();
}

class _ConverterState extends State<Converter> {
  final _formKey = GlobalKey<FormState>();
  final currencySelectionKey = GlobalKey<_CurrencySelectionState>();

  final amountController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    amountController.dispose();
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

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getSupportedCurrency(),
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (asyncSnapshot.hasError) {
          return Text(
            'Error: ${asyncSnapshot.error}',
          ); // TODO : Implement connection error and switch to rate saved
        }
        return Container(
          margin: EdgeInsets.all(20),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        margin: EdgeInsets.only(bottom: 30),
                        child: Form(
                          key: _formKey,
                          child: TextFormField(
                            keyboardType: TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9]+[,.]{0,1}[0-9]*'),
                              ),
                              TextInputFormatter.withFunction(
                                (oldValue, newValue) => newValue.copyWith(
                                  text: newValue.text.replaceAll('.', ','),
                                ),
                              ),
                            ],
                            decoration: InputDecoration(
                              labelText: 'Montant à convertir 💰',
                              hintText: 'Entrez le montant',
                              border: OutlineInputBorder(),
                            ),

                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Tu dois renseigner un montant";
                              }
                              return null;
                            },
                            controller: amountController,
                          ),
                        ),
                      ),
                      CurrencySelection(
                        key: currencySelectionKey,
                        currencies: asyncSnapshot.data!,
                        amountController: amountController,
                        formkey: _formKey,
                        db: widget.db,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 20),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () =>
                          currencySelectionKey.currentState?.convert(),
                      child: Text("Convertir"),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class CurrencySelection extends StatefulWidget {
  final Map<String, String> currencies;
  final TextEditingController amountController;
  final GlobalKey<FormState> formkey;

  final SharedDatabase db;

  const CurrencySelection({
    super.key,
    required this.currencies,
    required this.amountController,
    required this.formkey,
    required SharedDatabase this.db,
  });

  @override
  State<CurrencySelection> createState() => _CurrencySelectionState();
}

class _CurrencySelectionState extends State<CurrencySelection> {
  final selectedStartDeviseKey = GlobalKey<FormState>();
  final selectedEndDeviseKey = GlobalKey<FormState>();

  String? selectedStartDevise;
  String? selectedEndDevise;
  String text = "Le résultat s'affichera ici";

  String? deviseValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Tu dois renseigner une devise";
    }
    return null;
  }

  List<DropdownMenuItem<String>> currenciesDropdownMenu(
    String? excludedCurrencies,
  ) {
    return widget.currencies.entries
        .where((entry) => entry.key != excludedCurrencies)
        .map<DropdownMenuItem<String>>((entry) {
          return DropdownMenuItem<String>(
            value: entry.key,
            child: Text(
              '${entry.key} - ${entry.value}',
              overflow: TextOverflow.ellipsis,
            ),
          );
        })
        .toList();
  }

  void swap() {
    if (deviseValidator(selectedStartDevise) != null &&
        deviseValidator(selectedEndDevise) != null) {
      selectedStartDeviseKey.currentState!.validate();
      selectedEndDeviseKey.currentState!.validate();
    } else {
      setState(() {
        final temp = selectedStartDevise;
        selectedStartDevise = selectedEndDevise;
        selectedEndDevise = temp;
      });
    }
  }

  void convert() async {
    if (widget.formkey.currentState!.validate() &
        selectedStartDeviseKey.currentState!.validate() &
        selectedEndDeviseKey.currentState!.validate()) {
      final amount = widget.amountController.text.replaceAll(',', '.');
      final queryParameters = {
        'amount': amount,
        'base': selectedStartDevise,
        'symbols': selectedEndDevise,
      };
      var url = Uri.https('api.frankfurter.dev', 'v1/latest', queryParameters);
      var response = await http.get(url);

      if (response.statusCode == 200) {
        var result = jsonDecode(
          utf8.decode(response.bodyBytes),
        )["rates"][selectedEndDevise];
        setState(() {
          text =
              //Résultat : 100 USD = 92.13 EUR
              "Résultat : $amount $selectedStartDevise = $result $selectedEndDevise";
        });
        final conversion = ConversionsCompanion.insert(
          fromCurrency: selectedStartDevise!,
          toCurrency: selectedEndDevise!,
          amount: double.parse(amount),
          result: result,
          date: DateTime.now(),
        );
        widget.db.addConversion(conversion);
      } else {
        text =
            "Erreur HTTP ${response.statusCode} : ${utf8.decode(response.bodyBytes)}";
        throw Exception('Failed to convert currencies');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 30),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Form(
                  key: selectedStartDeviseKey,
                  child: DropdownButtonFormField(
                    initialValue: selectedStartDevise,
                    isExpanded: true,
                    items: currenciesDropdownMenu(selectedEndDevise),
                    validator: deviseValidator,
                    decoration: InputDecoration(
                      labelText: 'De',
                      border: OutlineInputBorder(),
                      helperText: '',
                    ),
                    onChanged: (value) {
                      setState(() {
                        selectedStartDevise = value!;
                      });
                    },
                  ),
                ),
              ),
              SizedBox(width: 10),
              Column(
                children: [
                  SizedBox(height: 4),
                  FloatingActionButton(
                    mini: true,
                    onPressed: swap,
                    tooltip: 'Inverser',
                    child: const Icon(Icons.compare_arrows),
                  ),
                ],
              ),
              SizedBox(width: 10),
              Expanded(
                child: Form(
                  key: selectedEndDeviseKey,
                  child: DropdownButtonFormField(
                    initialValue: selectedEndDevise,
                    isExpanded: true,
                    items: currenciesDropdownMenu(selectedStartDevise),
                    validator: deviseValidator,
                    decoration: InputDecoration(
                      labelText: 'À',
                      border: OutlineInputBorder(),
                      helperText: '',
                    ),
                    onChanged: (value) {
                      setState(() {
                        selectedEndDevise = value!;
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(margin: EdgeInsets.only(bottom: 30), child: Text(text)),
      ],
    );
  }
}
