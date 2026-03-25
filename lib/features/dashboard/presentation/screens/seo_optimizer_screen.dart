import 'package:createrai/commen/widgets/app_button.dart';
import 'package:createrai/core/theme/app_theme.dart';
import 'package:createrai/utils/device_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SeoOptimizerScreen extends StatefulWidget {
  final bool showBackButton;
  const SeoOptimizerScreen({super.key, this.showBackButton = true});

  @override
  State<SeoOptimizerScreen> createState() => _SeoOptimizerScreenState();
}

class _SeoOptimizerScreenState extends State<SeoOptimizerScreen> {
  final TextEditingController _topicController = TextEditingController();
  bool _isAnalyzing = false;
  bool _showResults = true;

  final List<_SeoKeyword> _keywords = const [
    _SeoKeyword(
      keyword: 'AI UI design tools',
      volume: '12.5K',
      difficulty: 'Low',
      score: 92,
    ),
    _SeoKeyword(
      keyword: 'prompt to UI generation',
      volume: '8.2K',
      difficulty: 'Low',
      score: 88,
    ),
    _SeoKeyword(
      keyword: 'future of web design 2024',
      volume: '18.1K',
      difficulty: 'Medium',
      score: 85,
    ),
    _SeoKeyword(
      keyword: 'AI design workflow',
      volume: '5.7K',
      difficulty: 'Low',
      score: 82,
    ),
    _SeoKeyword(
      keyword: 'obsidian UI trend',
      volume: '3.1K',
      difficulty: 'Low',
      score: 78,
    ),
  ];

  final _SeoMeta _metaResult = const _SeoMeta(
    title: 'How AI Is Revolutionizing UI Design in 2024 | Complete Guide',
    description:
        'Discover how AI-powered tools are transforming UI design. Learn prompt-to-UI workflows, obsidian design trends, and the creative strategies top agencies use.',
    tags: [
      'AI design',
      'UI design 2024',
      'prompt to UI',
      'design automation',
      'AI tools',
      'web design trends',
      'obsidian UI',
      'creative AI',
    ],
  );

  void _analyze() {
    if (_topicController.text.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _isAnalyzing = true;
      _showResults = false;
    });
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
          _showResults = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 20),
                _buildHeader(),
                const SizedBox(height: 20),
                _buildPromptInput(),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AppButton(
                      width: 0.5.toWidthPercent(context),
                      label: _isAnalyzing ? 'Analyzing...' : 'Analyze SEO',
                      icon: Icons.manage_search_rounded,
                      isLoading: _isAnalyzing,
                      onPressed: _isAnalyzing ? null : _analyze,
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                if (_isAnalyzing) _buildLoadingState(),
                if (_showResults && !_isAnalyzing) ...[
                  _buildSeoScoreCard(),
                  const SizedBox(height: 20),
                  _buildKeywordsSection(),
                  const SizedBox(height: 20),
                  _buildMetaSuggestions(),
                  const SizedBox(height: 20),
                  _buildTagsSection(),
                  const SizedBox(height: 20),
                  _buildAIInsight(),
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: AppTheme.background,
      elevation: 0,
      pinned: true,
      automaticallyImplyLeading: false,
      title: const Text(
        'SEO Optimizer',
        style: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: AppTheme.textPrimary,
        ),
      ),
      leading: widget.showBackButton
          ? IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: AppTheme.textSecondary,
                size: 20,
              ),
              onPressed: () => Navigator.of(context).pop(),
            )
          : null,
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShaderMask(
          shaderCallback: _gradientShader,
          child: const Text(
            'SEO INTELLIGENCE',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              fontFamily: 'Manrope',
              height: 1.1,
            ),
          ),
        ),
        SizedBox(height: 0.01.toHeightPercent(context)),
        const Text(
          'Dominate the',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
            fontFamily: 'Manrope',
            height: 1.1,
          ),
        ),
        ShaderMask(
          shaderCallback: _gradientShader,
          child: const Text(
            'algorithm.',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              fontFamily: 'Manrope',
              height: 1.1,
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'AI-powered keyword analysis & metadata generator.',
          style: TextStyle(fontSize: 15, color: AppTheme.textSecondary),
        ),
      ],
    );
  }

  static Shader _gradientShader(Rect bounds) {
    return const LinearGradient(
      colors: [AppTheme.secondary, Color(0xFF0077B6)],
    ).createShader(bounds);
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
            'VIDEO TOPIC OR URL',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.outline,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _topicController,
            style: const TextStyle(color: AppTheme.textPrimary, fontSize: 15),
            maxLines: 2,
            minLines: 1,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.white.withValues(alpha: 0.2),
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppTheme.secondary,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              hintText: 'e.g. How AI is changing UI design...',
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
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Padding(
      padding: EdgeInsets.all(32),
      child: Column(
        children: [
          CircularProgressIndicator(color: AppTheme.secondary, strokeWidth: 2),
          SizedBox(height: 16),
          Text(
            'AI is analyzing SEO potential...',
            style: TextStyle(color: AppTheme.outline, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildSeoScoreCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0D1B2A), Color(0xFF0D0D18)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.secondary.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          // Score ring
          SizedBox(
            width: 80,
            height: 80,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 80,
                  height: 80,
                  child: CircularProgressIndicator(
                    value: 0.87,
                    strokeWidth: 6,
                    color: AppTheme.secondary,
                    backgroundColor: AppTheme.secondary.withValues(alpha: 0.15),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '87',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.secondary,
                        fontFamily: 'Manrope',
                      ),
                    ),
                    Text(
                      '/100',
                      style: TextStyle(fontSize: 11, color: AppTheme.outline),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SEO Score',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                    fontFamily: 'Manrope',
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Your topic has excellent SEO potential with low competition keywords.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeywordsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Top Keywords',
              style: TextStyle(
                fontFamily: 'Manrope',
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            Text(
              'AI-ranked',
              style: TextStyle(fontSize: 12, color: AppTheme.outline),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ..._keywords.map(_buildKeywordRow),
      ],
    );
  }

  Widget _buildKeywordRow(_SeoKeyword kw) {
    final diffColor = kw.difficulty == 'Low'
        ? const Color(0xFF4CAF50)
        : kw.difficulty == 'Medium'
        ? const Color(0xFFFFB74D)
        : AppTheme.tertiary;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              kw.keyword,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: diffColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              kw.difficulty,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: diffColor,
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 45,
            child: Text(
              kw.volume,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.secondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetaSuggestions() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.title_rounded, size: 18, color: AppTheme.secondary),
              SizedBox(width: 8),
              Text(
                'Optimized Title',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              Clipboard.setData(ClipboardData(text: _metaResult.title));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Title copied!'),
                  backgroundColor: AppTheme.surfaceContainer,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            child: Text(
              _metaResult.title,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textPrimary,
                height: 1.4,
              ),
            ),
          ),
          const Divider(color: AppTheme.outlineVariant, height: 24),
          const Row(
            children: [
              Icon(
                Icons.description_rounded,
                size: 18,
                color: AppTheme.secondary,
              ),
              SizedBox(width: 8),
              Text(
                'Meta Description',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              Clipboard.setData(ClipboardData(text: _metaResult.description));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Description copied!'),
                  backgroundColor: AppTheme.surfaceContainer,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            child: Text(
              _metaResult.description,
              style: const TextStyle(
                fontSize: 13,
                color: AppTheme.textSecondary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Suggested Tags',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _metaResult.tags.map((tag) {
            return GestureDetector(
              onTap: () {
                Clipboard.setData(ClipboardData(text: tag));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('"$tag" copied!'),
                    backgroundColor: AppTheme.surfaceContainer,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                    color: AppTheme.secondary.withValues(alpha: 0.2),
                  ),
                ),
                child: Text(
                  '#$tag',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.secondary,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildAIInsight() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceHigh,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppTheme.secondary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SeoInsightIcon(),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Insight: Keyword Gap',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.secondary,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Your niche has a keyword gap in "AI design automation" — only 12% of competitors target this term, but it has 9.4K monthly searches. Including it in your title and description could boost discoverability by 34%.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SeoInsightIcon extends StatelessWidget {
  const _SeoInsightIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: AppTheme.secondaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(
        Icons.insights_rounded,
        color: AppTheme.secondary,
        size: 20,
      ),
    );
  }
}

class _SeoKeyword {
  final String keyword;
  final String volume;
  final String difficulty;
  final int score;

  const _SeoKeyword({
    required this.keyword,
    required this.volume,
    required this.difficulty,
    required this.score,
  });
}

class _SeoMeta {
  final String title;
  final String description;
  final List<String> tags;

  const _SeoMeta({
    required this.title,
    required this.description,
    required this.tags,
  });
}
