import 'package:createrai/commen/widgets/app_button.dart';
import 'package:createrai/core/theme/app_theme.dart';
import 'package:createrai/utils/device_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TitleGeneratorScreen extends StatefulWidget {
  final bool showBackButton;
  const TitleGeneratorScreen({super.key, this.showBackButton = false});

  @override
  State<TitleGeneratorScreen> createState() => _TitleGeneratorScreenState();
}

class _TitleGeneratorScreenState extends State<TitleGeneratorScreen> {
  final TextEditingController _promptController = TextEditingController();
  bool _isGenerating = false;
  bool _showResults = true;

  final List<_TitleResult> _titles = const [
    _TitleResult(
      text: 'Why 99% of Creators Fail in 2024 (And How to Be the 1%)',
      ctr: 9.4,
    ),
    _TitleResult(
      text: 'The Harsh Truth About Your First 1,000 Subscribers',
      ctr: 8.7,
    ),
    _TitleResult(
      text: 'Stop Doing This: 5 Mistakes Killing Your Channel Growth',
      ctr: 8.1,
    ),
    _TitleResult(
      text: 'How I Gained 100k Subs in 30 Days (Full Strategy)',
      ctr: 7.9,
    ),
    _TitleResult(
      text: 'The Secret Algorithm Hack Nobody Is Talking About',
      ctr: 7.3,
    ),
  ];

  void _generate() {
    if (_promptController.text.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _isGenerating = true;
      _showResults = false;
    });
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isGenerating = false;
          _showResults = true;
        });
      }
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
      // appBar: DefualtAppBarWidget(title: 'Title Generator'),
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(widget.showBackButton),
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
                      label: _isGenerating
                          ? 'Generating...'
                          : 'Generate Titles',
                      icon: Icons.bolt_rounded,
                      isLoading: _isGenerating,
                      onPressed: _isGenerating ? null : _generate,
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                if (_isGenerating) _buildLoadingState(),
                if (_showResults && !_isGenerating) ...[
                  _buildResultsHeader(),
                  const SizedBox(height: 16),
                  ..._titles.asMap().entries.map(
                    (e) => _buildTitleCard(e.value, e.key == 0),
                  ),
                  const SizedBox(height: 20),
                  _buildAIInsightCard(),
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(bool showBack) {
    return SliverAppBar(
      backgroundColor: AppTheme.background,
      elevation: 0,
      pinned: true,
      automaticallyImplyLeading: false,
      title: const Text(
        'Title Generator',
        style: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: AppTheme.textPrimary,
        ),
      ),
      leading: showBack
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

  // Widget _buildSubHeader() {
  //   return const Text(
  //     "What's your next viral masterpiece?",
  //     style: TextStyle(
  //       fontSize: 15,
  //       color: AppTheme.textSecondary,
  //       height: 1.4,
  //     ),
  //   );
  // }
  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShaderMask(
          shaderCallback: _primaryGradientShader,
          child: Text(
            'CREATIVE INPUT',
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
        Text(
          'What\'s your next',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
            fontFamily: 'Manrope',
            height: 1.1,
          ),
        ),
        ShaderMask(
          shaderCallback: _primaryGradientShader,
          child: Text(
            'viral masterpiece?',
            style: TextStyle(
              fontSize: 30,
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
          TextField(
            controller: _promptController,
            style: const TextStyle(color: AppTheme.textPrimary, fontSize: 15),
            maxLines: 2,
            minLines: 1,
            decoration: const InputDecoration(
              hintText: 'Describe your video topic or paste keywords...',
              hintStyle: TextStyle(
                color: AppTheme.outlineVariant,
                fontSize: 15,
              ),
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Padding(
      padding: EdgeInsets.all(32),
      child: Column(
        children: [
          CircularProgressIndicator(color: AppTheme.primary, strokeWidth: 2),
          SizedBox(height: 16),
          Text(
            'AI is crafting your viral titles...',
            style: TextStyle(color: AppTheme.outline, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsHeader() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Optimized Results',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
        Text(
          'AI-ranked by CTR',
          style: TextStyle(fontSize: 12, color: AppTheme.outline),
        ),
      ],
    );
  }

  Widget _buildTitleCard(_TitleResult result, bool isBest) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isBest
              ? AppTheme.primary.withValues(alpha: 0.4)
              : Colors.white.withValues(alpha: 0.06),
          width: isBest ? 1.5 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {
            Clipboard.setData(ClipboardData(text: result.text));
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
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isBest)
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryContainer,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: const Text(
                            '⚡ Best Performer',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.primary,
                            ),
                          ),
                        ),
                      Text(
                        result.text,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Icon(
                            Icons.mouse_rounded,
                            size: 12,
                            color: AppTheme.secondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Predicted CTR: ${result.ctr}%',
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppTheme.secondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(
                  Icons.copy_rounded,
                  size: 18,
                  color: AppTheme.outlineVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAIInsightCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceHigh,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppTheme.primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InsightIcon(),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Insight: Negative Hook Strategy',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primary,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Your topic performs best when using a "Loss Aversion" framing. Titles mentioning "mistakes" or "failures" are predicted to drive 14.2% more clicks than standard positive framing for your niche.',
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

class _InsightIcon extends StatelessWidget {
  const _InsightIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: AppTheme.primaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(
        Icons.psychology_rounded,
        color: AppTheme.primary,
        size: 20,
      ),
    );
  }
}

class _TitleResult {
  final String text;
  final double ctr;

  const _TitleResult({required this.text, required this.ctr});
}
