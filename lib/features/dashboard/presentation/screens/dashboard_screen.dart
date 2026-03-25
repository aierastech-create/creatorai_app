import 'package:createrai/core/theme/app_theme.dart';
import 'package:createrai/features/dashboard/presentation/screens/history_screen.dart';
import 'package:createrai/features/dashboard/presentation/screens/profile_screen.dart';
import 'package:createrai/features/dashboard/presentation/screens/script_generator_screen.dart';
import 'package:createrai/features/dashboard/presentation/screens/seo_optimizer_screen.dart';
import 'package:createrai/features/dashboard/presentation/screens/title_generator_screen.dart';
import 'package:createrai/features/dashboard/presentation/screens/video_ideas_screen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      _HomeTab(onFeatureTap: _onFeatureTap),
      const TitleGeneratorScreen(),
      const HistoryScreen(),
      const ProfileScreen(),
    ];
  }

  void _onFeatureTap(String featureKey) {
    switch (featureKey) {
      case 'videoIdeas':
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const VideoIdeasScreen()));
        break;
      case 'titles':
        //setState(() => _selectedIndex = 1);
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => const TitleGeneratorScreen(showBackButton: true),
          ),
        );
        break;
      case 'scripts':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const ScriptGeneratorScreen()),
        );
        break;
      case 'seo':
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const SeoOptimizerScreen()));
        break;
      case 'history':
        setState(() => _selectedIndex = 2);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // If on a non-home tab, go back to Home; otherwise allow normal back.
      canPop: _selectedIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _selectedIndex != 0) {
          setState(() => _selectedIndex = 0);
        }
      },
      child: Scaffold(
        backgroundColor: AppTheme.background,
        body: IndexedStack(index: _selectedIndex, children: _screens),
        bottomNavigationBar: _buildBottomNav(),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.08),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.grid_view_rounded, 'HOME'),
              _buildNavItem(1, Icons.auto_awesome, 'GENERATE'),
              _buildNavItem(2, Icons.history, 'HISTORY'),
              _buildNavItem(3, Icons.person_outline, 'PROFILE'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: isSelected
            ? BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              )
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppTheme.primary : AppTheme.outline,
              size: 22,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: isSelected ? AppTheme.primary : AppTheme.outline,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Home Tab
// ──────────────────────────────────────────────

class _HomeTab extends StatelessWidget {
  final void Function(String) onFeatureTap;

  const _HomeTab({required this.onFeatureTap});

  static const List<Map<String, dynamic>> _features = [
    {
      'key': 'videoIdeas',
      'title': 'Video\nIdeas',
      'description': 'Generate trending concepts for your next upload.',
      'icon': Icons.lightbulb_outline,
      'iconColor': AppTheme.primary,
      'accentIcon': Icons.lightbulb,
    },
    {
      'key': 'titles',
      'title': 'Titles',
      'description': 'High-CTR titles optimized for engagement hooks.',
      'icon': Icons.title,
      'iconColor': AppTheme.secondary,
      'accentIcon': Icons.text_fields,
    },
    {
      'key': 'scripts',
      'title': 'Scripts',
      'description': 'Complete video outlines and full-length scripts.',
      'icon': Icons.article_outlined,
      'iconColor': AppTheme.tertiary,
      'accentIcon': Icons.description,
    },
    {
      'key': 'seo',
      'title': 'SEO',
      'description': 'Keywords and metadata to beat the algorithm.',
      'icon': Icons.search,
      'iconColor': AppTheme.primary,
      'accentIcon': Icons.manage_search,
    },
  ];

  static const List<Map<String, dynamic>> _recentActivity = [
    {
      'title': '10 AI Future Tech Ideas',
      'subtitle': 'VIDEO IDEAS • 2 HOURS AGO',
      'icon': Icons.auto_awesome,
      'iconColor': AppTheme.primary,
      'iconBg': AppTheme.primaryContainer,
    },
    {
      'title': 'The Secret of Productivity',
      'subtitle': 'TITLES • 5 HOURS AGO',
      'icon': Icons.bolt,
      'iconColor': Color(0xFFFFD700),
      'iconBg': Color(0xFF2A2510),
    },
    {
      'title': 'Creator Economy 2024 Deep-Dive',
      'subtitle': 'SCRIPTS • YESTERDAY',
      'icon': Icons.format_list_bulleted,
      'iconColor': AppTheme.tertiary,
      'iconBg': AppTheme.tertiaryContainer,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            _buildHeader(),
            const SizedBox(height: 28),
            _buildFeaturesGrid(context),
            const SizedBox(height: 32),
            _buildRecentActivity(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppTheme.background,
      elevation: 0,
      title: ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [AppTheme.primary, Color(0xFF8B6DFF)],
        ).createShader(bounds),
        child: const Text(
          'CreatorAI',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w800,
            fontFamily: 'Manrope',
            letterSpacing: 0.3,
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: CircleAvatar(
            radius: 18,
            backgroundColor: AppTheme.primaryContainer,
            child: const Icon(Icons.person, color: AppTheme.primary, size: 20),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello,',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
            fontFamily: 'Manrope',
            height: 1.1,
          ),
        ),
        ShaderMask(
          shaderCallback: _primaryGradientShader,
          child: Text(
            'Creator!',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              fontFamily: 'Manrope',
              height: 1.1,
            ),
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Your next viral hit is just a prompt away.',
          style: TextStyle(fontSize: 15, color: AppTheme.textSecondary),
        ),
      ],
    );
  }

  static Shader _primaryGradientShader(Rect bounds) {
    return const LinearGradient(
      colors: [AppTheme.primary, Color(0xFF8B6DFF)],
    ).createShader(bounds);
  }

  Widget _buildFeaturesGrid(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.7,
      ),
      itemCount: _features.length,
      itemBuilder: (context, index) =>
          _buildFeatureCard(context, _features[index]),
    );
  }

  Widget _buildFeatureCard(BuildContext context, Map<String, dynamic> feature) {
    final iconColor = feature['iconColor'] as Color;
    return Material(
      color: AppTheme.surfaceContainer,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => onFeatureTap(feature['key'] as String),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.06),
              width: 1,
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: iconColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      feature['icon'] as IconData,
                      color: iconColor,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Opacity(
                    opacity: 0.2,
                    child: Icon(
                      feature['accentIcon'] as IconData,
                      color: iconColor,
                      size: 36,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                feature['title'] as String,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                  fontFamily: 'Manrope',
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                feature['description'] as String,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                  height: 1.4,
                ),
              ),
              const Spacer(),
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    color: iconColor,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivity() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Activity',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Manrope',
                  color: AppTheme.textPrimary,
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'VIEW ALL',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primary,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ..._recentActivity.map(_buildActivityItem),
        ],
      ),
    );
  }

  Widget _buildActivityItem(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceHigh,
        borderRadius: BorderRadius.circular(16),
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
              color: item['iconBg'] as Color,
            ),
            child: Icon(
              item['icon'] as IconData,
              color: item['iconColor'] as Color,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['title'] as String,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item['subtitle'] as String,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.outline,
                    letterSpacing: 0.3,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppTheme.outline, size: 20),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Profile Tab
// ──────────────────────────────────────────────
