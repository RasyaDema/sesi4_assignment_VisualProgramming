import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CounterProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Global State Codelab',
      home: CounterListPage(),
    );
  }
}

/// =========================
/// Global State Provider
/// =========================
class CounterModel {
  String label;
  int value;
  CounterModel({required this.label, this.value = 0});
}

class CounterProvider with ChangeNotifier {
  final List<CounterModel> _counters = [CounterModel(label: "Counter 1")];

  List<CounterModel> get counters => List.unmodifiable(_counters);

  void addCounter() {
    _counters.add(CounterModel(label: "Counter ${_counters.length + 1}"));
    notifyListeners();
  }

  void removeCounter(int index) {
    _counters.removeAt(index);
    notifyListeners();
  }

  void increment(int index) {
    _counters[index].value++;
    notifyListeners();
  }

  void decrement(int index) {
    if (_counters[index].value > 0) {
      _counters[index].value--;
      notifyListeners();
    }
  }
}

/// =========================
/// UI
/// =========================
class CounterListPage extends StatelessWidget {
  const CounterListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CounterProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Global State Counters"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => provider.addCounter(),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: provider.counters.length,
        itemBuilder: (context, index) {
          final counter = provider.counters[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(counter.label),
              subtitle: Text("Value: ${counter.value}"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                      onPressed: () => provider.decrement(index),
                      icon: const Icon(Icons.remove)),
                  IconButton(
                      onPressed: () => provider.increment(index),
                      icon: const Icon(Icons.add)),
                  IconButton(
                      onPressed: () => provider.removeCounter(index),
                      icon: const Icon(Icons.delete)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
