class QuoteModel {
  final String data;
  const QuoteModel({required this.data});
  factory QuoteModel.fromJson(Map<String, dynamic> json) => QuoteModel(
    data: json['data'][0]?.toString() ?? 'Some ugar',
  );
}
