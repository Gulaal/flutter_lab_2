import 'package:music_randomizer/models/history_quote_model.dart';
import 'package:flutter/material.dart';

class HistoryCard extends StatelessWidget {
  final HistoryQuoteModel model;
  const HistoryCard({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 120,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
            )
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(model.datas[0]),
        ),
      ),
    );
  }
}