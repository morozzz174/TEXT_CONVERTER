import 'package:flutter/material.dart';
import '../providers/converter_provider.dart';

class ConverterSelector extends StatelessWidget {
  final String selectedConverter;
  final bool isPremium;
  final ValueChanged<String> onChanged;

  const ConverterSelector({
    Key? key,
    required this.selectedConverter,
    required this.isPremium,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Выберите конвертер',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: selectedConverter,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              items: ConverterProvider.allConverters.map((converter) {
                final isPremiumConverter = ConverterProvider.premiumConverters.contains(converter);
                return DropdownMenuItem(
                  value: converter,
                  child: Row(
                    children: [
                      Text(_getConverterName(converter)),
                      const SizedBox(width: 8),
                      if (isPremiumConverter)
                        const Icon(Icons.star, size: 16, color: Colors.amber),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  onChanged(value);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  String _getConverterName(String converter) {
    const names = {
      'uppercase': 'UPPERCASE',
      'lowercase': 'lowercase',
      'reverse': 'Реверс текста',
      'wordcount': 'Счёт слов',
      'md5': 'MD5 хеш',
      'sha256': 'SHA-256 хеш',
      'base64': 'Base64',
      'morse': 'Азбука Морзе',
      'binary': 'Бинарный код',
    };
    return names[converter] ?? converter;
  }
}
