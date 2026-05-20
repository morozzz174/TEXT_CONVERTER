import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subscription_provider.dart';
import '../providers/converter_provider.dart';
import '../widgets/converter_selector.dart';
import '../widgets/premium_banner.dart';
import 'subscription_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController _inputController;

  @override
  void initState() {
    super.initState();
    _inputController = TextEditingController();
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Text Converter Pro'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => _showAbout(context),
          ),
        ],
      ),
      body: Consumer2<ConverterProvider, SubscriptionProvider>(
        builder: (context, converterProvider, subProvider, child) {
          // Проверяем, доступен ли выбранный конвертер
          final bool isConverterLocked = 
              ConverterProvider.premiumConverters.contains(converterProvider.selectedConverter) &&
              !subProvider.isPremium;

          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Баннер подписки если не премиум
                    if (!subProvider.isPremium)
                      const PremiumBanner(),
                    
                    const SizedBox(height: 16),

                    // Селектор конвертера
                    ConverterSelector(
                      selectedConverter: converterProvider.selectedConverter,
                      isPremium: subProvider.isPremium,
                      onChanged: (value) {
                        if (ConverterProvider.premiumConverters.contains(value) && 
                            !subProvider.isPremium) {
                          _showPremiumDialog(context);
                        } else {
                          converterProvider.setSelectedConverter(value);
                        }
                      },
                    ),

                    const SizedBox(height: 24),

                    // Входной текст
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Входной текст',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _inputController,
                              decoration: InputDecoration(
                                hintText: 'Введите текст...',
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                              ),
                              maxLines: 6,
                              minLines: 4,
                              onChanged: (value) {
                                converterProvider.setInputText(value);
                              },
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton.icon(
                                  onPressed: () {
                                    _inputController.clear();
                                    converterProvider.clear();
                                  },
                                  icon: const Icon(Icons.delete_outline),
                                  label: const Text('Очистить'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Кнопка конвертации
                    ElevatedButton.icon(
                      onPressed: () {
                        converterProvider.convert();
                      },
                      icon: const Icon(Icons.swap_horiz),
                      label: const Text('Преобразовать'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Выходной текст
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Результат',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey,
                                  ),
                                ),
                                if (converterProvider.outputText.isNotEmpty)
                                  IconButton(
                                    onPressed: () {
                                      _copyToClipboard(converterProvider.outputText);
                                    },
                                    icon: const Icon(Icons.content_copy),
                                    iconSize: 18,
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            SelectableText(
                              converterProvider.outputText.isEmpty
                                  ? 'Результат появится здесь'
                                  : converterProvider.outputText,
                              style: TextStyle(
                                fontSize: 14,
                                color: converterProvider.outputText.isEmpty 
                                    ? Colors.grey 
                                    : null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),

              // Блокирующий слой для премиум функций
              if (isConverterLocked)
                Container(
                  color: Colors.black54,
                  child: Center(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.lock, size: 48, color: Colors.amber),
                            const SizedBox(height: 16),
                            const Text(
                              'Премиум функция',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Подпишитесь на премиум для доступа к этой функции',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const SubscriptionScreen(),
                                  ),
                                );
                              },
                              child: const Text('Подписаться'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  void _copyToClipboard(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Скопировано в буфер обмена'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showPremiumDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Премиум функция'),
        content: const Text('Эта функция доступна только с подпиской. Хотите подписаться?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SubscriptionScreen(),
                ),
              );
            },
            child: const Text('Подписаться'),
          ),
        ],
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('О приложении'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Text Converter Pro v1.0.0'),
            SizedBox(height: 8),
            Text('Мощный инструмент для преобразования текста'),
            SizedBox(height: 16),
            Text('Функции:'),
            Text('• Базовые: UPPERCASE, lowercase, reverse, счет слов'),
            Text('• Премиум: MD5, SHA256, Base64, Morse, Binary'),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Закрыть'),
          ),
        ],
      ),
    );
  }
}
