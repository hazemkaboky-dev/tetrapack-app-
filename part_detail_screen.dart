import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/part.dart';
import '../theme.dart';

class PartDetailScreen extends StatelessWidget {
  final Part part;
  const PartDetailScreen({super.key, required this.part});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        backgroundColor: AppTheme.bgMid,
        title: Text(part.id,
          style: const TextStyle(
            fontFamily: 'monospace', fontSize: 16,
            color: AppTheme.accent, fontWeight: FontWeight.bold,
          )),
        actions: [
          IconButton(
            icon: const Icon(Icons.copy, color: AppTheme.textSub),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: part.id));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('تم نسخ ${part.id}'),
                  backgroundColor: AppTheme.bgCard,
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon + type badge
            Row(children: [
              Container(
                width: 60, height: 60,
                decoration: BoxDecoration(
                  color: part.isElectrical
                    ? AppTheme.accent.withOpacity(0.1)
                    : const Color(0xFF8b5cf6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(part.isElectrical ? '⚡' : '🔩',
                    style: const TextStyle(fontSize: 28)),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.border,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(part.label,
                      style: const TextStyle(fontSize: 12, color: AppTheme.textSub)),
                  ),
                  const SizedBox(height: 6),
                  if (part.assembly.isNotEmpty)
                    Text(part.assembly,
                      style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                ],
              )),
            ]),

            const SizedBox(height: 24),

            // Part number - big
            _Section(
              title: 'رقم البارت نمبر',
              child: Row(children: [
                Expanded(
                  child: Text(part.id,
                    style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.w800,
                      color: AppTheme.textMain, fontFamily: 'monospace',
                      letterSpacing: 1.2,
                    )),
                ),
                IconButton(
                  icon: const Icon(Icons.copy_rounded, color: AppTheme.accent, size: 22),
                  onPressed: () => Clipboard.setData(ClipboardData(text: part.id)),
                ),
              ]),
            ),

            const SizedBox(height: 14),

            // Name
            _Section(
              title: 'الاسم / الوصف',
              child: Text(part.name,
                style: const TextStyle(
                  fontSize: 17, color: AppTheme.textMain,
                  fontWeight: FontWeight.w600, height: 1.5,
                )),
            ),

            if (part.assembly.isNotEmpty) ...[
              const SizedBox(height: 14),
              _Section(
                title: 'التجمّع / الوحدة',
                child: Text(part.assembly,
                  style: const TextStyle(fontSize: 15, color: AppTheme.textSub)),
              ),
            ],

            if (part.qty.isNotEmpty) ...[
              const SizedBox(height: 14),
              _Section(
                title: 'الكمية المرجعية',
                child: Text(part.qty,
                  style: const TextStyle(
                    fontSize: 20, color: Color(0xFF10b981),
                    fontWeight: FontWeight.w800,
                  )),
              ),
            ],

            const SizedBox(height: 14),

            // Sources
            _Section(
              title: 'المصادر',
              child: Wrap(spacing: 8, runSpacing: 8,
                children: part.sources.map((s) {
                  final color = AppTheme.srcColors[s] ?? AppTheme.textSub;
                  final icon  = AppTheme.srcIcons[s]  ?? '📄';
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      border: Border.all(color: color.withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text('$icon  $s',
                      style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 13)),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 24),

            // Manual references info box
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.bgMid,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('📋 مراجع الأدلة',
                    style: TextStyle(color: AppTheme.accent, fontWeight: FontWeight.w700, fontSize: 13)),
                  const SizedBox(height: 10),
                  ...part.sources.map((s) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(children: [
                      Text(AppTheme.srcIcons[s] ?? '📄'),
                      const SizedBox(width: 8),
                      Text(_manualName(s),
                        style: const TextStyle(color: AppTheme.textSub, fontSize: 13)),
                    ]),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _manualName(String s) => {
    'SPC': 'Spare Parts Catalogue — SPC-3712777-0101',
    'MM':  'Maintenance Manual — MM-3468451-0110',
    'EM':  'Electrical Manual — EM-3468455-0103',
    'IM':  'Installation Manual — IM-3468453-0107',
    'OM':  'Operation Manual — OM-3468452-0107',
  }[s] ?? s;
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;
  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title,
        style: const TextStyle(fontSize: 11, color: AppTheme.textMuted,
          fontWeight: FontWeight.w600, letterSpacing: 0.8)),
      const SizedBox(height: 6),
      child,
    ]);
  }
}
