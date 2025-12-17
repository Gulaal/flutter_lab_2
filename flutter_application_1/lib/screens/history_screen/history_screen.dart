import 'package:music_randomizer/models/history_quote_model.dart';
import 'package:music_randomizer/screens/history_screen/history_card.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  Future<List<HistoryQuoteModel>> _loadHistory() async {
    try {
      final sp = await SharedPreferences.getInstance();
      final datas1 = sp.getKeys().toList();

      final history = <HistoryQuoteModel>[];

      for (var data in datas1) {
        final datas2 = sp.getStringList(data) ?? [];

        final historyModel = HistoryQuoteModel(datas: datas2);

        history.add(historyModel);
      }

      return history;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('LOLXD'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HistoryScreen()),
              );
            },
            icon: Icon(Icons.history),
          ),
          SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder(
          future: _loadHistory(),
          builder: (_, snapshot) {
            if (snapshot.hasError) {
              return ErrorStateWidget();
            } else if (snapshot.hasData) {
              if ((snapshot.data ?? []).isEmpty) {
                return EmptyHistoryState();
              } else {
                return HistoryList(models: snapshot.data!);
              }
            } else {
              return LoadingStateWidget();
            }
          },
        ),
      ),
    );
  }
}

class HistoryList extends StatelessWidget {
  final List<HistoryQuoteModel> models;
  const HistoryList({super.key, required this.models});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (_, index) => HistoryCard(model: models[index]),
      separatorBuilder: (_, __) => SizedBox(height: 16),
      itemCount: models.length,
    );
  }
}

class EmptyHistoryState extends StatelessWidget {
  const EmptyHistoryState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('History is empty'));
  }
}

class LoadingStateWidget extends StatelessWidget {
  const LoadingStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator());
  }
}

class ErrorStateWidget extends StatelessWidget {
  const ErrorStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Some error happens'));
  }
}
