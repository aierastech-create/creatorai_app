import 'package:createrai/commen/widgets/app_button.dart';
import 'package:createrai/core/theme/app_theme.dart';
import 'package:createrai/utils/device_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ScriptGeneratorScreen extends StatefulWidget {
  final bool showBackButton;
  const ScriptGeneratorScreen({super.key, this.showBackButton = true});

  @override
  State<ScriptGeneratorScreen> createState() => _ScriptGeneratorScreenState();
}

class _ScriptGeneratorScreenState extends State<ScriptGeneratorScreen> {
  final TextEditingController _topicController = TextEditingController();
  bool _isGenerating = false;
  bool _showResults = true;
  String _selectedTone = 'Conversational';
  String _selectedLength = 'Medium (5-8 min)';

  final List<String> _toneOptions = [
    'Conversational',
    'Professional',
    'Humorous',
    'Educational',
    'Storytelling',
  ];

  final List<String> _lengthOptions = [
    'Short (2-4 min)',
    'Medium (5-8 min)',
    'Long (10-15 min)',
    'Deep Dive (20+ min)',
  ];

  final List<_ScriptSection> _scriptSections = const [
    _ScriptSection(
      label: 'HOOK',
      icon: Icons.flash_on_rounded,
      iconColor: AppTheme.tertiary,
      content:
          '"Welcome back to the channel. Today, we\'re diving into the future—specifically, how AI is no longer just a tool, but your co-pilot in UI design."',
    ),
    _ScriptSection(
      label: 'INTRO',
      icon: Icons.play_circle_outline_rounded,
      iconColor: AppTheme.secondary,
      content:
          '"Did you know that 80% of designers are currently using AI but only 5% are using it correctly? I\'m going to show you the secret workflows that top agencies are keeping behind closed doors."',
    ),
    _ScriptSection(
      label: 'MAIN CONTENT',
      icon: Icons.article_rounded,
      iconColor: AppTheme.primary,
      content:
          '• Breakdown of the \'The Digital Curator\' design philosophy.\n• Why obsidian surfaces and ethereal lighting are trending in 2024.\n• Live demo of prompt-to-UI generation using modern frameworks.',
    ),
    _ScriptSection(
      label: 'CLOSING',
      icon: Icons.mic_rounded,
      iconColor: Color(0xFFFFD700),
      content:
          '"If you found this useful, hit the subscribe button for more high-end design insights. Let me know in the comments: Is AI replacing designers or empowering them?"',
    ),
  ];

  void _generate() {
    if (_topicController.text.trim().isEmpty) return;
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
                      label: _isGenerating
                          ? 'Generating...'
                          : 'Generate Script',
                      icon: Icons.auto_awesome,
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
                  ..._scriptSections.map(_buildSectionCard),
                  const SizedBox(height: 16),
                  _buildCopyAllButton(),
                  const SizedBox(height: 20),
                  _buildAITip(),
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
        'Script Generator',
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
            'SCRIPT STUDIO',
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
          'Create your next',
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
            'viral script.',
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
          'AI writes the hook, body, and CTA for you.',
          style: TextStyle(fontSize: 15, color: AppTheme.textSecondary),
        ),
      ],
    );
  }

  static Shader _gradientShader(Rect bounds) {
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
          // Topic Input
          const Text(
            'VIDEO TOPIC',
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
                  color: AppTheme.primary,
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
          SizedBox(height: 0.02.toHeightPercent(context)),

          // Tone Selector
          const Text(
            'TONE',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.outline,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          _buildChipSelector(
            _toneOptions,
            _selectedTone,
            (v) => setState(() => _selectedTone = v),
          ),
          SizedBox(height: 0.02.toHeightPercent(context)),

          // Length Selector
          const Text(
            'LENGTH',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.outline,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          _buildChipSelector(
            _lengthOptions,
            _selectedLength,
            (v) => setState(() => _selectedLength = v),
          ),
        ],
      ),
    );
  }

  Widget _buildChipSelector(
    List<String> options,
    String selected,
    ValueChanged<String> onSelect,
  ) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((option) {
        final isSelected = option == selected;
        return GestureDetector(
          onTap: () => onSelect(option),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppTheme.primaryContainer
                  : AppTheme.surfaceHigh,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(
                color: isSelected
                    ? AppTheme.primary.withValues(alpha: 0.5)
                    : Colors.white.withValues(alpha: 0.08),
              ),
            ),
            child: Text(
              option,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isSelected ? AppTheme.primary : AppTheme.textSecondary,
              ),
            ),
          ),
        );
      }).toList(),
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
            'AI is writing your script...',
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
          'Your Script',
          style: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
        Text(
          'AI-structured',
          style: TextStyle(fontSize: 12, color: AppTheme.outline),
        ),
      ],
    );
  }

  Widget _buildSectionCard(_ScriptSection section) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {
            Clipboard.setData(ClipboardData(text: section.content));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${section.label} copied!'),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: section.iconColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        section.icon,
                        color: section.iconColor,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      section.label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: section.iconColor,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.copy_rounded,
                      size: 16,
                      color: AppTheme.outlineVariant,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  section.content,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textPrimary,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCopyAllButton() {
    return Material(
      color: AppTheme.surfaceContainer,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          final allText = _scriptSections
              .map((s) => '[ ${s.label} ]\n${s.content}')
              .join('\n\n');
          Clipboard.setData(ClipboardData(text: allText));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Full script copied!'),
              backgroundColor: AppTheme.surfaceContainer,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.copy_all_rounded, size: 18, color: AppTheme.primary),
              SizedBox(width: 8),
              Text(
                'Copy Entire Script',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAITip() {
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
          _TipIcon(),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Tip: Hook Structure',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primary,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Videos with a strong question-based hook in the first 5 seconds see 23% higher retention. This script uses a "Did you know" hook for maximum curiosity.',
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

class _TipIcon extends StatelessWidget {
  const _TipIcon();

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
        Icons.tips_and_updates_rounded,
        color: AppTheme.primary,
        size: 20,
      ),
    );
  }
}

class _ScriptSection {
  final String label;
  final IconData icon;
  final Color iconColor;
  final String content;

  const _ScriptSection({
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.content,
  });
}
