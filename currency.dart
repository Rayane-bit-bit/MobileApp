import 'package:flutter/material.dart';
List<String> currencies = [
  'USD',
  'EUR',
  'GBP',
  'LBP',
  'SAR',
  'AED',
  'CAD',
  'AUD',
  'JPY',
  'KWD',
  'CHF',
  'CNY',
  'INR',
  'EGP',
  'TRY',
  'QAR',
  'JOD',
  'BHD',
  'SGD',
  'HKD',
];
// Exchange rates compared to USD
Map<String, double> exchangeRates = {
  'USD': 1.0,
  'EUR': 0.92,
  'GBP': 0.79,
  'LBP': 89500.0,
  'SAR': 3.75,
  'AED': 3.67,
  'CAD': 1.36,
  'AUD': 1.52,
  'JPY': 150.0,
  'KWD': 0.31,
  'CHF': 0.90,
  'CNY': 7.25,
  'INR': 83.0,
  'EGP': 48.0,
  'TRY': 32.0,
  'QAR': 3.64,
  'JOD': 0.71,
  'BHD': 0.38,
  'SGD': 1.34,
  'HKD': 7.80,
};
double convert(double amount, String from, String to) {

  double amountInUSD = amount / exchangeRates[from]!;
  double convertedAmount = amountInUSD * exchangeRates[to]!;

  return convertedAmount;
}

