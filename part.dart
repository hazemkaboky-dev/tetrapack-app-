class Part {
  final String id;
  final String name;
  final String type;
  final String label;
  final String assembly;
  final String qty;
  final List<String> sources;

  const Part({
    required this.id,
    required this.name,
    required this.type,
    required this.label,
    this.assembly = '',
    this.qty = '',
    required this.sources,
  });

  bool get isElectrical => type == 'electrical';

  String get sourcesText => sources.join(' · ');

  Map<String, dynamic> toMap() => {
    'id': id, 'name': name, 'type': type,
    'label': label, 'assembly': assembly,
    'qty': qty, 'sources': sources.join(','),
  };

  String get searchText => '$id $name $assembly $label'.toLowerCase();
}
