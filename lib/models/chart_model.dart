// models/chart_model.dart
// Modelo de dados para cada gráfico criado pelo usuário

class ChartModel {
  final String id;
  final String title;
  final List<ChartEntry> entries;
  final DateTime createdAt;

  ChartModel({
    required this.id,
    required this.title,
    required this.entries,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'entries': entries.map((e) => e.toJson()).toList(),
        'createdAt': createdAt.toIso8601String(),
      };

  factory ChartModel.fromJson(Map<String, dynamic> json) => ChartModel(
        id: json['id'],
        title: json['title'],
        entries: (json['entries'] as List)
            .map((e) => ChartEntry.fromJson(e))
            .toList(),
        createdAt: DateTime.parse(json['createdAt']),
      );
}

class ChartEntry {
  final String label; // Eixo X
  final double value; // Eixo Y

  ChartEntry({required this.label, required this.value});

  Map<String, dynamic> toJson() => {'label': label, 'value': value};

  factory ChartEntry.fromJson(Map<String, dynamic> json) =>
      ChartEntry(label: json['label'], value: (json['value'] as num).toDouble());
}
