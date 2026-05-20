import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class ConverterProvider extends ChangeNotifier {
  String _inputText = '';
  String _outputText = '';
  String _selectedConverter = 'uppercase';

  String get inputText => _inputText;
  String get outputText => _outputText;
  String get selectedConverter => _selectedConverter;

  // Бесплатные конвертеры
  static const List<String> freeConverters = [
    'uppercase',
    'lowercase',
    'reverse',
    'wordcount',
  ];

  // Премиум конвертеры
  static const List<String> premiumConverters = [
    'md5',
    'sha256',
    'base64',
    'morse',
    'binary',
  ];

  // Все доступные конвертеры
  static List<String> get allConverters => [...freeConverters, ...premiumConverters];

  void setInputText(String text) {
    _inputText = text;
    notifyListeners();
  }

  void setSelectedConverter(String converter) {
    _selectedConverter = converter;
    notifyListeners();
  }

  void convert() {
    if (_inputText.isEmpty) {
      _outputText = '';
      notifyListeners();
      return;
    }

    try {
      switch (_selectedConverter) {
        case 'uppercase':
          _outputText = _inputText.toUpperCase();
          break;
        case 'lowercase':
          _outputText = _inputText.toLowerCase();
          break;
        case 'reverse':
          _outputText = _inputText.split('').reversed.join('');
          break;
        case 'wordcount':
          final words = _inputText.trim().isEmpty ? 0 : _inputText.trim().split(RegExp(r'\s+')).length;
          final characters = _inputText.length;
          final sentences = _inputText.split(RegExp(r'[.!?]+')).where((s) => s.trim().isNotEmpty).length;
          _outputText = 'Слов: $words\nСимволов: $characters\nПредложений: $sentences';
          break;
        case 'md5':
          final bytes = utf8.encode(_inputText);
          final digest = md5.convert(bytes);
          _outputText = digest.toString();
          break;
        case 'sha256':
          final bytes = utf8.encode(_inputText);
          final digest = sha256.convert(bytes);
          _outputText = digest.toString();
          break;
        case 'base64':
          final bytes = utf8.encode(_inputText);
          _outputText = base64Encode(bytes);
          break;
        case 'morse':
          _outputText = _toMorse(_inputText);
          break;
        case 'binary':
          _outputText = _toBinary(_inputText);
          break;
        default:
          _outputText = 'Неизвестный конвертер';
      }
    } catch (e) {
      _outputText = 'Ошибка: $e';
    }
    notifyListeners();
  }

  String _toMorse(String text) {
    const morseCode = {
      'A': '.-', 'B': '-...', 'C': '-.-.', 'D': '-..', 'E': '.', 'F': '..-.',
      'G': '--.', 'H': '....', 'I': '..', 'J': '.---', 'K': '-.-', 'L': '.-..',
      'M': '--', 'N': '-.', 'O': '---', 'P': '.--.', 'Q': '--.-', 'R': '.-.',
      'S': '...', 'T': '-', 'U': '..-', 'V': '...-', 'W': '.--', 'X': '-..-',
      'Y': '-.--', 'Z': '--..', '0': '-----', '1': '.----', '2': '..---',
      '3': '...--', '4': '....-', '5': '.....', '6': '-....', '7': '--...',
      '8': '---..', '9': '----.', ' ': '/',
    };

    return text.toUpperCase().split('').map((char) {
      return morseCode[char] ?? char;
    }).join(' ');
  }

  String _toBinary(String text) {
    return text.codeUnits.map((code) {
      return code.toRadixString(2).padLeft(8, '0');
    }).join(' ');
  }

  void clear() {
    _inputText = '';
    _outputText = '';
    notifyListeners();
  }
}
