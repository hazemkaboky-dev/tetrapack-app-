import 'package:flutter/material.dart';
import '../data/search_service.dart';
import '../models/part.dart';
import '../theme.dart';
import 'part_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final _ctrl = TextEditingController();
  final _focus = FocusNode();
  String _filter = 'all';
  List<Part> _results = [];
  bool _searched = false;
  late AnimationController _animCtrl;

  static const _filters = [
    ('all',          'الكل'),
    ('spare_part',   '🔩 قطع غيار'),
    ('electrical',   '⚡ كهرباء'),
    ('Fastener',     '🔩 براغي'),
    ('Bearing/Seal', '⭕ محامل'),
    ('Motor',        '⚙️ موتورات'),
    ('Sensor',       '📡 سنسورات'),
    ('Drive',        '🔗 ناقلات'),
    ('Consumable',   '🧴 مستهلكات'),
  ];

  static const _quickSearch = [
    'BEARING', 'SCREW', 'MOTOR', 'SENSOR',
    'SEAL', 'CHAIN', 'VALVE', 'BELT', 'GUIDE',
  ];

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _ctrl.addListener(_onQueryChanged);
  }

  void _onQueryChanged() {
    final q = _ctrl.text;
    setState(() {
      _searched = q.isNotEmpty || _filter != 'all';
      _results = SearchService.search(query: q, filter: _filter);
    });
  }

  void _setFilter(String f) {
    setState(() {
      _filter = f;
      _searched = _ctrl.text.isNotEmpty || f != 'all';
      _results = SearchService.search(query: _ctrl.text, filter: f);
    });
  }

  void _clearSearch() {
    _ctrl.clear();
    setState(() { _searched = false; _results = []; _filter = 'all'; });
  }

  void _openDetail(Part p) {
    Navigator.push(context,
      MaterialPageRoute(builder: (_) => PartDetailScreen(part: p)));
  }

  @override
  void dispose() {
    _ctrl.dispose(); _focus.dispose(); _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: Column(children: [
        _buildHeader(),
        Expanded(
          child: _searched
            ? _buildResults()
            : _buildHome(),
        ),
      ]),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0b1e3d), Color(0xFF0f2a5a)],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 12, offset: Offset(0, 4))],
      ),
      child: SafeArea(bottom: false, child: Column(children: [
        // Title row
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: Row(children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFf59e0b), Color(0xFFd97706)]),
                borderRadius: BorderRadius.circular(13),
                boxShadow: [BoxShadow(color: AppTheme.accent.withOpacity(0.3), blurRadius: 10)],
              ),
              child: const Center(child: Text('🏭', style: TextStyle(fontSize: 22))),
            ),
            const SizedBox(width: 12),
            const Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tetra Pak CBP 30 Speed',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.textMain)),
                Text('قاعدة بيانات القطع والمكونات',
                  style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
              ],
            )),
            const Column(children: [
              Text('2,600', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppTheme.accent)),
              Text('قطعة', style: TextStyle(fontSize: 10, color: AppTheme.textMuted)),
            ]),
          ]),
        ),

        // Search bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: TextField(
            controller: _ctrl,
            focusNode: _focus,
            textDirection: TextDirection.rtl,
            style: const TextStyle(color: AppTheme.textMain, fontSize: 15),
            decoration: InputDecoration(
              hintText: 'ابحث باسم القطعة أو رقم البارت...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _ctrl.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close_rounded, color: AppTheme.textMuted),
                    onPressed: _clearSearch,
                  )
                : null,
            ),
          ),
        ),

        // Filter chips
        SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            itemCount: _filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final (key, label) = _filters[i];
              final active = _filter == key;
              return GestureDetector(
                onTap: () => _setFilter(key),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: active ? AppTheme.accent.withOpacity(0.12) : AppTheme.bgDark,
                    border: Border.all(
                      color: active ? AppTheme.accent : AppTheme.border,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(label,
                    style: TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w700,
                      color: active ? AppTheme.accent : AppTheme.textMuted,
                    )),
                ),
              );
            },
          ),
        ),
      ])),
    );
  }

  Widget _buildResults() {
    if (_results.isEmpty) {
      return Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('🔍', style: TextStyle(fontSize: 48)),
          const SizedBox(height: 14),
          const Text('لا توجد نتائج',
            style: TextStyle(color: AppTheme.textSub, fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text('جرّب رقم البارت أو الاسم بالإنجليزية',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 13)),
          const SizedBox(height: 20),
          TextButton(onPressed: _clearSearch,
            child: const Text('مسح البحث', style: TextStyle(color: AppTheme.accent))),
        ]),
      );
    }

    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
        child: Row(children: [
          Text('${_results.length} نتيجة${_results.length >= 100 ? " (أول 100)" : ""}',
            style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
        ]),
      ),
      Expanded(
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(14, 4, 14, 20),
          itemCount: _results.length,
          itemBuilder: (_, i) => _PartCard(part: _results[i], onTap: () => _openDetail(_results[i])),
        ),
      ),
    ]);
  }

  Widget _buildHome() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Stats
        Row(children: [
          _StatCard(num: '2,426', label: 'SPC', icon: '📦', color: const Color(0xFF8b5cf6)),
          const SizedBox(width: 10),
          _StatCard(num: '316',   label: 'MM',  icon: '🛠️', color: const Color(0xFFef4444)),
          const SizedBox(width: 10),
          _StatCard(num: '978',   label: 'EM',  icon: '⚡', color: AppTheme.accent),
        ]),

        const SizedBox(height: 22),

        // Quick search
        const Text('🔍  بحث سريع',
          style: TextStyle(color: AppTheme.textMuted, fontSize: 12, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8,
          children: _quickSearch.map((s) => GestureDetector(
            onTap: () { _ctrl.text = s; _onQueryChanged(); _focus.requestFocus(); },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.bgMid,
                border: Border.all(color: AppTheme.border),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(s, style: const TextStyle(color: AppTheme.textSub, fontSize: 12)),
            ),
          )).toList(),
        ),

        const SizedBox(height: 24),

        // Manuals
        const Text('📋  الأدلة المُدمجة',
          style: TextStyle(color: AppTheme.textMuted, fontSize: 12, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),

        ...[
          ('SPC', 'Spare Parts Catalogue', 'كتالوج قطع الغيار الكامل', 1769, 2426, '📦', const Color(0xFF8b5cf6)),
          ('MM',  'Maintenance Manual',   'دليل الصيانة الشاملة',       1247,  316, '🛠️', const Color(0xFFef4444)),
          ('EM',  'Electrical Manual',    'الكهرباء والتوصيلات',          321,   27, '⚡', AppTheme.accent),
          ('IM',  'Installation Manual',  'التركيب والإعداد',             347,   18, '🔧', const Color(0xFF3b82f6)),
          ('OM',  'Operation Manual',     'التشغيل والصيانة',             261,   35, '📖', const Color(0xFF10b981)),
        ].map((m) {
          final (code, title, sub, pages, count, icon, color) = m;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GestureDetector(
              onTap: () { _ctrl.text = code; _onQueryChanged(); },
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.bgMid,
                  border: Border.all(color: AppTheme.border),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(children: [
                  Container(
                    width: 46, height: 46,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(child: Text(icon, style: const TextStyle(fontSize: 22))),
                  ),
                  const SizedBox(width: 14),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(code, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: color)),
                      Text(title, style: const TextStyle(fontSize: 12, color: AppTheme.textSub)),
                      Text('$sub · $pages صفحة', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                    ],
                  )),
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text('$count', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: color)),
                    const Text('قطعة', style: TextStyle(fontSize: 10, color: AppTheme.textMuted)),
                  ]),
                ]),
              ),
            ),
          );
        }),
      ]),
    );
  }
}

class _PartCard extends StatelessWidget {
  final Part part;
  final VoidCallback onTap;
  const _PartCard({required this.part, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: AppTheme.bgMid,
          border: Border.all(color: AppTheme.border),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: part.isElectrical
                ? AppTheme.accent.withOpacity(0.08)
                : const Color(0xFF8b5cf6).withOpacity(0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(part.isElectrical ? '⚡' : '🔩',
                style: const TextStyle(fontSize: 18)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(part.id,
                style: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w800,
                  color: AppTheme.textMain, fontFamily: 'monospace',
                )),
              const SizedBox(height: 2),
              Text(part.name,
                maxLines: 1, overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: AppTheme.textSub)),
              const SizedBox(height: 5),
              Row(children: [
                _Tag(text: part.label, color: AppTheme.border, textColor: AppTheme.textMuted),
                const SizedBox(width: 4),
                ...part.sources.map((s) => Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: _Tag(
                    text: s,
                    color: (AppTheme.srcColors[s] ?? AppTheme.textSub).withOpacity(0.15),
                    textColor: AppTheme.srcColors[s] ?? AppTheme.textSub,
                    bold: true,
                  ),
                )),
                if (part.qty.isNotEmpty) ...[
                  const SizedBox(width: 4),
                  Text('×${part.qty}',
                    style: const TextStyle(fontSize: 10, color: Color(0xFF10b981), fontWeight: FontWeight.w700)),
                ],
              ]),
            ],
          )),
          const Icon(Icons.chevron_right_rounded, color: AppTheme.border, size: 20),
        ]),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String text;
  final Color color, textColor;
  final bool bold;
  const _Tag({required this.text, required this.color, required this.textColor, this.bold = false});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
    child: Text(text, style: TextStyle(fontSize: 10, color: textColor,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400)),
  );
}

class _StatCard extends StatelessWidget {
  final String num, label, icon;
  final Color color;
  const _StatCard({required this.num, required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.bgMid,
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(children: [
        Text(icon, style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 4),
        Text(num, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: color)),
        Text(label, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
      ]),
    ),
  );
}
