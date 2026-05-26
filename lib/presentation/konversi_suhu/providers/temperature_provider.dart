import 'package:flutter/material.dart';

class TemperatureProvider extends ChangeNotifier {
  String _selectedFrom = 'Celsius';
  String _selectedTo = 'Fahrenheit';
  double _result = 0.0;
  bool _hasResult = false;
  String _inputText = '';

  String get selectedFrom => _selectedFrom;
  String get selectedTo => _selectedTo;
  double get result => _result;
  bool get hasResult => _hasResult;
  String get inputText => _inputText;

  void setFrom(String unit) {
    _selectedFrom = unit;
    _convert();
    notifyListeners();
  }

  void setTo(String unit) {
    _selectedTo = unit;
    _convert();
    notifyListeners();
  }

  void setInputText(String text) {
    _inputText = text;
    _convert();
    notifyListeners();
  }

  void _convert() {
    double input = double.tryParse(_inputText) ?? 0.0;
    if (_inputText.isEmpty) {
      _hasResult = false;
      return;
    }

    double celsius;

    // Convert input to Celsius first
    switch (_selectedFrom) {
      case 'Celsius':
        celsius = input;
        break;
      case 'Fahrenheit':
        celsius = (input - 32) * 5 / 9;
        break;
      case 'Reamur':
        celsius = input * 5 / 4;
        break;
      case 'Kelvin':
        celsius = input - 273.15;
        break;
      default:
        celsius = input;
    }

    // Convert Celsius to target unit
    double finalResult;
    switch (_selectedTo) {
      case 'Celsius':
        finalResult = celsius;
        break;
      case 'Fahrenheit':
        finalResult = (celsius * 9 / 5) + 32;
        break;
      case 'Reamur':
        finalResult = celsius * 4 / 5;
        break;
      case 'Kelvin':
        finalResult = celsius + 273.15;
        break;
      default:
        finalResult = celsius;
    }

    _result = finalResult;
    _hasResult = true;
  }
}
