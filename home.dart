import 'package:flutter/material.dart';
import 'currency.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String amount='';
  String fromCurrency='USD';
  String toCurrency='EUR'; 
  String result='0.00';

void convertCurrency() {
  double value = double.tryParse(amount) ?? 0;

  double convertedAmount = convert(
    value,
    fromCurrency,
    toCurrency,
  );

  setState(() {
    result = convertedAmount.toStringAsFixed(2);
  });
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.deepPurple,
    appBar: AppBar(
      title: const Text('Currency Converter'),
      centerTitle: true,
      backgroundColor: Colors.deepPurple,
      foregroundColor: Colors.white,
    ),
    body: Center(
      child: Column(
        children: [
          const SizedBox(height: 30),

          const Text(
            'Enter Amount',
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'Enter amount',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                amount = value;
              },
            ),
          ),

          const Text(
            'From Currency',
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),

          DropdownButton<String>(
            value: fromCurrency,
            dropdownColor: Colors.deepPurple,
            style: const TextStyle(color: Colors.white),
            items: currencies
                .map((currency) {
              return DropdownMenuItem(
                value: currency,
                child: Text(currency),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                fromCurrency = value!;
              });
            },
          ),

          const Text(
            'To Currency',
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),

          DropdownButton<String>(
            value: toCurrency,
            dropdownColor: Colors.deepPurple,
            style: const TextStyle(color: Colors.white),
            items: currencies
                .map((currency) {
              return DropdownMenuItem(
                value: currency,
                child: Text(currency),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                toCurrency = value!;
              });
            },
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: convertCurrency,
            child: const Text('Convert'),
          ),

          const SizedBox(height: 20),

          Text(
            'Result: $result $toCurrency',
            style: const TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}
}
