import 'package:music_randomizer/business_logic/randomize_controller.dart';
import 'package:music_randomizer/models/quote_model.dart';
import 'package:music_randomizer/screens/history_screen/history_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RandomizeScreen extends StatefulWidget {
  const RandomizeScreen({super.key});

  @override
  State<RandomizeScreen> createState() => _RandomizeScreenState();
}

class _RandomizeScreenState extends State<RandomizeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Main ugar'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
            icon: const Icon(Icons.history),
          ),
          const SizedBox(width: 8,),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Expanded(
                child: Consumer<RandomizeController>(
                  builder: (context, controller, child) {
                    switch (controller.state) {
                      case RandomState.idle:
                        return const IdleStateWidget();
                      case RandomState.loading:
                        return const LoadingStateWidget();
                      case RandomState.error:
                        return const ErrorStateWidget();
                      case RandomState.success:
                        return QuoteStateWidget(model: controller.model!);
                    }
                  },
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  final provider = Provider.of<RandomizeController>(
                    context,
                    listen: false,
                  );
                  provider.getRandomQuote();
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.indigoAccent,
                  ),
                  child: const Text(
                    'Random ugar',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class IdleStateWidget extends StatelessWidget {
  const IdleStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Generate some ugar'));
  }
}

class LoadingStateWidget extends StatelessWidget {
  const LoadingStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}

class ErrorStateWidget extends StatelessWidget {
  const ErrorStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Some error happens'));
  }
}

class QuoteStateWidget extends StatelessWidget {
  final QuoteModel model;
  const QuoteStateWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Ugar:', style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 8),
        Text(model.data),
      ],
    );
  }
}
