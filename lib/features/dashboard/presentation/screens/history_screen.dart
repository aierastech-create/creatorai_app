import 'package:createrai/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  int _selectedFilter = 0;

  final List<String> _filters = [
    'All',
    'Video Ideas',
    'Titles',
    'Scripts',
    'SEO',
  ];

  final List<_HistoryItem> _items = const [
    _HistoryItem(
      title: '10 Tech Video Ideas',
      type: 'Video Ideas',
      timeLabel: '2 hours ago',
      icon: Icons.lightbulb_outline_rounded,
      iconColor: AppTheme.primary,
      iconBg: AppTheme.primaryContainer,
      isRecent: true,
    ),
    _HistoryItem(
      title: 'SEO for Minecraft',
      type: 'SEO',
      timeLabel: '5 hours ago',
      icon: Icons.search_rounded,
      iconColor: AppTheme.secondary,
      iconBg: AppTheme.secondaryContainer,
      isRecent: true,
    ),
    _HistoryItem(
      title: 'Viral Script for Cooking',
      type: 'Scripts',
      timeLabel: 'Oct 24, 2023',
      icon: Icons.article_outlined,
      iconColor: AppTheme.tertiary,
      iconBg: AppTheme.tertiaryContainer,
      isRecent: false,
    ),
    _HistoryItem(
      title: 'Instagram Reel Caption Pack',
      type: 'Titles',
      timeLabel: 'Oct 24, 2023',
      icon: Icons.title_rounded,
      iconColor: AppTheme.primary,
      iconBg: AppTheme.primaryContainer,
      isRecent: false,
    ),
    _HistoryItem(
      title: 'Why I Quit My 9-5 — 5 Titles',
      type: 'Titles',
      timeLabel: 'Oct 23, 2023',
      icon: Icons.title_rounded,
      iconColor: AppTheme.primary,
      iconBg: AppTheme.primaryContainer,
      isRecent: false,
    ),
    _HistoryItem(
      title: 'AI Tools for Creators — Ideas',
      type: 'Video Ideas',
      timeLabel: 'Oct 22, 2023',
      icon: Icons.lightbulb_outline_rounded,
      iconColor: AppTheme.primary,
      iconBg: AppTheme.primaryContainer,
      isRecent: false,
    ),
  ];

  List<_HistoryItem> get _filteredItems {
    if (_selectedFilter == 0) return _items;
    return _items
        .where((item) => item.type == _filters[_selectedFilter])
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        title: const Text(
          'Your History',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppTheme.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.search_rounded,
              color: AppTheme.textSecondary,
              size: 22,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFilterChips(),
          Expanded(
            child: _filteredItems.isEmpty
                ? _buildEmptyState()
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                    children: [
                      if (_filteredItems.any((i) => i.isRecent)) ...[
                        _buildGroupLabel('Today'),
                        const SizedBox(height: 10),
                        ..._filteredItems
                            .where((i) => i.isRecent)
                            .map(_buildHistoryCard),
                        const SizedBox(height: 20),
                      ],
                      if (_filteredItems.any((i) => !i.isRecent)) ...[
                        _buildGroupLabel('Earlier'),
                        const SizedBox(height: 10),
                        ..._filteredItems
                            .where((i) => !i.isRecent)
                            .map(_buildHistoryCard),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 52,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedFilter == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedFilter = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8, top: 10, bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.primary
                    : AppTheme.surfaceContainer,
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  color: isSelected
                      ? AppTheme.primary
                      : Colors.white.withValues(alpha: 0.08),
                ),
              ),
              child: Center(
                child: Text(
                  _filters[index],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? AppTheme.background
                        : AppTheme.textSecondary,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGroupLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: AppTheme.outline,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildHistoryCard(_HistoryItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: item.iconBg,
            ),
            child: Icon(item.icon, color: item.iconColor, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: item.iconBg,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        item.type,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: item.iconColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '• ${item.timeLabel}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppTheme.outline,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(
              Icons.more_vert_rounded,
              color: AppTheme.outline,
              size: 20,
            ),
            color: AppTheme.surfaceHigh,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: 'copy',
                child: Text(
                  'Copy',
                  style: TextStyle(color: AppTheme.textPrimary, fontSize: 14),
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Text(
                  'Delete',
                  style: TextStyle(color: AppTheme.error, fontSize: 14),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history_rounded, size: 64, color: AppTheme.outlineVariant),
          SizedBox(height: 16),
          Text(
            'No history yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textSecondary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Your generated content will appear here.',
            style: TextStyle(fontSize: 14, color: AppTheme.outline),
          ),
        ],
      ),
    );
  }
}

class _HistoryItem {
  final String title;
  final String type;
  final String timeLabel;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final bool isRecent;

  const _HistoryItem({
    required this.title,
    required this.type,
    required this.timeLabel,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.isRecent,
  });
}
