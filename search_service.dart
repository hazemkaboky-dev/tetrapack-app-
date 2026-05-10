import '../models/part.dart';
import '../data/parts_data.dart';

class SearchService {
  static List<Part> search({
    String query = '',
    String filter = 'all',
    int limit = 100,
  }) {
    final q = query.trim().toLowerCase();

    return kAllParts.where((p) {
      // Type filter
      if (filter == 'spare_part' && p.isElectrical) return false;
      if (filter == 'electrical' && !p.isElectrical) return false;
      if (filter != 'all' && filter != 'spare_part' && filter != 'electrical') {
        if (p.label != filter) return false;
      }
      // Text search
      if (q.isEmpty) return true;
      return p.searchText.contains(q) || p.id.contains(q);
    }).take(limit).toList();
  }

  static Map<String, int> get stats {
    int spare = 0, elec = 0;
    final labels = <String, int>{};
    for (final p in kAllParts) {
      if (p.isElectrical) elec++; else spare++;
      labels[p.label] = (labels[p.label] ?? 0) + 1;
    }
    return {'total': kAllParts.length, 'spare': spare, 'electrical': elec, ...labels};
  }
}
