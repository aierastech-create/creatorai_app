import 'package:createrai/commen/widgets/app_button.dart';
import 'package:createrai/core/theme/app_theme.dart';
import 'package:createrai/utils/device_size.dart';
import 'package:flutter/material.dart';

class VideoIdeasScreen extends StatefulWidget {
  const VideoIdeasScreen({super.key});

  @override
  State<VideoIdeasScreen> createState() => _VideoIdeasScreenState();
}

class _VideoIdeasScreenState extends State<VideoIdeasScreen> {
  final TextEditingController _promptController = TextEditingController();
  bool _isGenerating = false;

  final List<_IdeaCard> _ideas = const [
    _IdeaCard(
      title: 'The "Invisible" Productivity Hack You\'re Missing',
      description:
          'A deep dive into flow-state triggers specifically for developers and designers.',
      tag: 'Trending',
      tagColor: AppTheme.primary,
      tagBg: AppTheme.primaryContainer,
    ),
    _IdeaCard(
      title: 'Why I\'m Quitting My 9-5 (The Reality)',
      description:
          'Honest storytelling about the transition to full-time content creation.',
      tag: 'Hot',
      tagColor: AppTheme.tertiary,
      tagBg: AppTheme.tertiaryContainer,
    ),
    _IdeaCard(
      title: 'Is the New M3 MacBook Pro Overkill?',
      description:
          'Benchmark testing for creators who actually use heavy video editing tools.',
      tag: 'Tech',
      tagColor: AppTheme.secondary,
      tagBg: AppTheme.secondaryContainer,
    ),
    _IdeaCard(
      title: '5 AI Tools That Will Replace Your Entire Workflow',
      description:
          'Practical walkthrough of tools that automate editing, thumbnails, and SEO.',
      tag: 'AI',
      tagColor: AppTheme.primary,
      tagBg: AppTheme.primaryContainer,
    ),
    _IdeaCard(
      title: 'The "Consistency Trap" Nobody Talks About',
      description:
          'Why posting every day can actually hurt your channel growth, and what to do instead.',
      tag: 'Strategy',
      tagColor: AppTheme.secondary,
      tagBg: AppTheme.secondaryContainer,
    ),
  ];

  void _generate() {
    if (_promptController.text.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() => _isGenerating = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _isGenerating = false);
    });
  }

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildPromptInput(),
                const SizedBox(height: 28),
                _buildSectionHeader(),
                const SizedBox(height: 16),
                ..._ideas.map(_buildIdeaCard),
                _buildPoweredBy(),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      backgroundColor: AppTheme.background,
      elevation: 0,
      pinned: true,
      expandedHeight: 120,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        title: const Text(
          'Video Ideas',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppTheme.textPrimary,
          ),
        ),
        background: Container(color: AppTheme.background),
      ),
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
          color: AppTheme.textSecondary,
          size: 20,
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
    );
  }

  Widget _buildPromptInput() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'YOUR NICHE',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.outline,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _promptController,
            style: const TextStyle(color: AppTheme.textPrimary, fontSize: 15),
            maxLines: 2,
            minLines: 1,
            decoration: InputDecoration(
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.white.withValues(alpha: 0.15),
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.white.withValues(alpha: 0.2),
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppTheme.primary, width: 1.5),
                borderRadius: BorderRadius.circular(14),
              ),
              hintText: 'e.g. Tech, Cooking, Finance...',
              hintStyle: const TextStyle(
                color: AppTheme.outlineVariant,
                fontSize: 15,
              ),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
            ),
          ),
          SizedBox(height: 0.02.toHeightPercent(context)),
          const Text(
            'VIDEO TYPE',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.outline,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _promptController,
            style: const TextStyle(color: AppTheme.textPrimary, fontSize: 15),
            maxLines: 1,
            minLines: 1,
            decoration: InputDecoration(
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.white.withValues(alpha: 0.15),
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.white.withValues(alpha: 0.2),
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppTheme.primary, width: 1.5),
                borderRadius: BorderRadius.circular(14),
              ),
              hintText: 'Shorts, Long-form, Tutorial...',
              hintStyle: const TextStyle(
                color: AppTheme.outlineVariant,
                fontSize: 15,
              ),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
            ),
          ),
          SizedBox(height: 0.02.toHeightPercent(context)),
          AppButton(
            label: _isGenerating ? 'Generating...' : 'Generate Ideas',
            icon: Icons.auto_awesome,
            isLoading: _isGenerating,
            onPressed: _isGenerating ? null : _generate,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Suggested for You',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppTheme.primaryContainer,
            borderRadius: BorderRadius.circular(100),
          ),
          child: const Text(
            '5 ideas',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppTheme.primary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIdeaCard(_IdeaCard idea) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: idea.tagBg,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        idea.tag,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: idea.tagColor,
                        ),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.bookmark_border_rounded,
                        color: AppTheme.outline,
                        size: 20,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  idea.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  idea.description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _actionChip(
                      Icons.title_rounded,
                      'Make Title',
                      AppTheme.primary,
                      AppTheme.primaryContainer,
                    ),
                    const SizedBox(width: 8),
                    _actionChip(
                      Icons.article_outlined,
                      'Write Script',
                      AppTheme.secondary,
                      AppTheme.secondaryContainer,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _actionChip(IconData icon, String label, Color color, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPoweredBy() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: Text(
          'Powered by CreatorAI v4.2',
          style: TextStyle(
            fontSize: 12,
            color: AppTheme.outlineVariant,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}

class _IdeaCard {
  final String title;
  final String description;
  final String tag;
  final Color tagColor;
  final Color tagBg;

  const _IdeaCard({
    required this.title,
    required this.description,
    required this.tag,
    required this.tagColor,
    required this.tagBg,
  });
}
