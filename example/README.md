# FAB Example - Hello World

This is a minimal Flutter app used for the FAB Proof of Concept.

## What it does

Displays "Hello FAB! 🌉" with a counter — perfect for testing Hot Reload.

## How to use

This is **not** meant to be run with `flutter run` directly (which requires a Mac for iOS).

Instead, it's used by FAB to:
1. Build an IPA on GitHub Actions.
2. Sign it on Windows.
3. Install it on an iPhone.
4. Hot Reload as you edit `lib/main.dart`.

## Setup (after `flutter create`)

```bash
# This README is here as a placeholder.
# To actually create the example app, run on a machine with Flutter installed:

cd repo-ready
flutter create example --org com.fabtools --platforms ios,android
cd example
# Then customize lib/main.dart per the template below.
```

## Recommended `lib/main.dart`

```dart
import 'package:flutter/material.dart';

void main() => runApp(const FabExampleApp());

class FabExampleApp extends StatelessWidget {
  const FabExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FAB Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;

  void _increment() => setState(() => _counter++);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Apple Bridge')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Hello FAB! 🌉',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              'Edit this text and save — Hot Reload should update on your iPhone.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 32),
            Text(
              'Counter: $_counter',
              style: const TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _increment,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

## Why a counter?

The counter tests **state preservation during Hot Reload**:
1. Tap the + button a few times.
2. Edit the title text in the code.
3. Save → Hot Reload triggers.
4. Verify: text changed, but counter value preserved. ✅

If the counter resets to 0, you got Hot **Restart** instead of Hot **Reload** — not as good.
