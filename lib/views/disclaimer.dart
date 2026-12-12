import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/providers/app.dart';
import 'package:fl_clash/widgets/widgets.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/widgets.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

/// True only after "Agree" and the restatement; any other way out declines.
Future<bool> requestDisclaimerConsent() async {
  return await BaseNavigator.push<bool>(
        rootNavigatorKey.currentContext!,
        const DisclaimerView(requireConsent: true),
      ) ??
      false;
}

class DisclaimerView extends StatefulWidget {
  final bool requireConsent;

  const DisclaimerView({super.key, this.requireConsent = false});

  @override
  State<DisclaimerView> createState() => _DisclaimerViewState();
}

class _DisclaimerViewState extends State<DisclaimerView> {
  // 完整《用户协议、免责声明与政策附件》（Markdown）。
  static const _assetPath = 'assets/docs/disclaimer.md';

  static const _maxContentWidth = 880.0;
  static const _mobileGutter = 16.0;
  static const _desktopGutter = 24.0;
  static const _desktopTopPadding = 40.0;

  String? _markdown;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _loadMarkdown();
  }

  Future<void> _loadMarkdown() async {
    try {
      final data = await rootBundle.loadString(_assetPath);
      if (mounted) {
        setState(() => _markdown = data);
      }
    } catch (error) {
      if (mounted) {
        setState(() => _loadError = error);
      }
    }
  }

  Future<void> _openLink(String? href) async {
    if (href == null || href.isEmpty) {
      return;
    }
    final uri = Uri.tryParse(href);
    if (uri == null) {
      return;
    }
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  MarkdownStyleSheet _buildStyleSheet(BuildContext context) {
    final colorScheme = context.colorScheme;
    final body = AppTextStyle.subheadline.of(context).copyWith(
          color: colorScheme.onSurfaceVariant,
          height: 1.75,
        );
    return MarkdownStyleSheet(
      p: body,
      h1: AppTextStyle.title2.of(context, emphasized: true).copyWith(
            color: colorScheme.onSurface,
            height: 1.35,
          ),
      h2: AppTextStyle.headline.of(context).copyWith(
            color: colorScheme.onSurface,
            height: 1.4,
          ),
      h3: body.copyWith(
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
        height: 1.4,
      ),
      h4: body.copyWith(
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),
      a: body.copyWith(
        color: colorScheme.primary,
        decoration: TextDecoration.underline,
        decorationColor: colorScheme.primary,
      ),
      listBullet: body,
      blockquote: body,
      blockquoteDecoration: BoxDecoration(
        color: context.raisedSurfaceLevel.colorOf(colorScheme),
        borderRadius: BorderRadius.circular(12),
        border: Border(
          left: BorderSide(color: colorScheme.primary, width: 3),
        ),
      ),
      blockquotePadding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      code: body.copyWith(
        fontFamily: 'JetBrainsMono',
        backgroundColor: context.raisedSurfaceLevel.colorOf(colorScheme),
      ),
      codeblockDecoration: BoxDecoration(
        color: context.raisedSurfaceLevel.colorOf(colorScheme),
        borderRadius: BorderRadius.circular(12),
      ),
      horizontalRuleDecoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: colorScheme.outlineVariant, width: 1),
        ),
      ),
      tableHead: body.copyWith(
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),
      tableBody: body,
      tableBorder: TableBorder.all(
        color: colorScheme.outlineVariant,
        width: 0.8,
      ),
      tableCellsPadding:
          const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      tableColumnWidth: const FlexColumnWidth(),
    );
  }

  Widget _buildBody(BuildContext context, {required EdgeInsets padding}) {
    if (_loadError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            '协议内容加载失败，请稍后重试。',
            style: AppTextStyle.subheadline
                .of(context)
                .copyWith(color: context.colorScheme.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    if (_markdown == null) {
      // 本地 asset 读取通常在首帧内完成，无需额外加载指示器。
      return const SizedBox.shrink();
    }
    return ListView(
      padding: padding,
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: MarkdownBody(
              data: _markdown!,
              selectable: true,
              styleSheet: _buildStyleSheet(context),
              onTapLink: (text, href, title) => _openLink(href),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    if (!widget.requireConsent) {
      return Scaffold(
        title: appLocalizations.disclaimer,
        // 隐藏标题旁的返回箭头，仅保留“免责声明”标题；系统返回键/手势仍可退出。
        showLeading: false,
        body: _buildBody(
          context,
          padding: const EdgeInsets.symmetric(horizontal: _mobileGutter)
              .copyWith(
            top: context.contentTopPadding,
            bottom: context.bottomInset + 24,
          ),
        ),
      );
    }
    return Consumer(
      builder: (context, ref, _) {
        if (ref.watch(isMobileViewProvider)) {
          return Scaffold(
            title: appLocalizations.disclaimer,
            // 强制同意页不显示返回箭头，只能“退出”或“同意”。
            showLeading: false,
            body: _ConsentLayout(
              maxWidth: _maxContentWidth,
              gutter: _mobileGutter,
              compact: true,
              child: _buildBody(
                context,
                padding: const EdgeInsets.symmetric(
                  horizontal: _mobileGutter,
                ).copyWith(
                  top: context.contentTopPadding,
                  bottom: 32,
                ),
              ),
            ),
          );
        }
        return Surface(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: SafeArea(
            child: _ConsentLayout(
              maxWidth: _maxContentWidth,
              gutter: _desktopGutter,
              compact: false,
              child: _buildBody(
                context,
                padding: const EdgeInsets.fromLTRB(
                  _desktopGutter,
                  _desktopTopPadding,
                  _desktopGutter,
                  32,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ConsentLayout extends StatelessWidget {
  final double maxWidth;
  final double gutter;
  final bool compact;
  final Widget child;

  const _ConsentLayout({
    required this.maxWidth,
    required this.gutter,
    required this.compact,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: child),
        _ConsentBar(maxWidth: maxWidth, gutter: gutter, compact: compact),
      ],
    );
  }
}

class _ConsentBar extends StatelessWidget {
  final double maxWidth;
  final double gutter;
  final bool compact;

  const _ConsentBar({
    required this.maxWidth,
    required this.gutter,
    required this.compact,
  });

  Widget _buildExitButton(BuildContext context) {
    return ElasticButton(
      child: OutlinedButton(
        onPressed: () {
          Navigator.of(context).pop(false);
        },
        child: Text(context.appLocalizations.exit),
      ),
    );
  }

  Future<void> _handleAgree(BuildContext context) async {
    final restated = await dialogs.showCommonDialog<bool>(
      context: context,
      dismissible: false,
      child: const _RestateDialog(),
    );
    if (restated == true && context.mounted) {
      Navigator.of(context).pop(true);
    }
  }

  Widget _buildAgreeButton(BuildContext context) {
    return ElasticButton(
      child: FilledButton(
        onPressed: () => _handleAgree(context),
        child: Text(context.appLocalizations.agree),
      ),
    );
  }

  Widget _buildCompactActions(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildExitButton(context)),
        const SizedBox(width: 12),
        Expanded(child: _buildAgreeButton(context)),
      ],
    );
  }

  Widget _buildActions(BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        _buildExitButton(context),
        const SizedBox(width: 12),
        _buildAgreeButton(context),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: SurfaceLevel.page.colorOf(context.colorScheme),
      ),
      child: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth + gutter * 2),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: gutter, vertical: 12),
              child: compact
                  ? _buildCompactActions(context)
                  : _buildActions(context),
            ),
          ),
        ),
      ),
    );
  }
}

enum _Restatement {
  partial,
  diverged,
  complete;

  static _Restatement of(TextEditingValue value, String statement) {
    if (value.text.trim() == statement) {
      return complete;
    }
    // Pinyin or kana still being composed is not part of the restatement yet.
    final composing = value.composing;
    final committed = value.isComposingRangeValid
        ? composing.textBefore(value.text) + composing.textAfter(value.text)
        : value.text;
    return statement.startsWith(committed.trimLeft()) ? partial : diverged;
  }
}

class _RestateDialog extends StatefulWidget {
  const _RestateDialog();

  @override
  State<_RestateDialog> createState() => _RestateDialogState();
}

class _RestateDialogState extends State<_RestateDialog> {
  final _controller = TextEditingController();
  bool _acknowledged = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildStatement(String statement) {
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: context.raisedSurfaceLevel.colorOf(context.colorScheme),
        shape: AppShape.lg,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: SelectableText(
          statement,
          style: AppTextStyle.subheadline.of(context).copyWith(height: 1.6),
        ),
      ),
    );
  }

  Widget _buildDialog({
    required String title,
    required String tip,
    required String statement,
    required bool canConfirm,
    required Widget confirmation,
  }) {
    final appLocalizations = context.appLocalizations;
    return AlertDialog(
      title: title,
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(false);
          },
          child: Text(appLocalizations.cancel),
        ),
        TextButton(
          onPressed: canConfirm
              ? () {
                  Navigator.of(context).pop(true);
                }
              : null,
          child: Text(appLocalizations.confirm),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            tip,
            style: AppTextStyle.subheadline
                .of(context)
                .copyWith(color: context.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          _buildStatement(statement),
          const SizedBox(height: 16),
          confirmation,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final statement = appLocalizations.disclaimerNoServiceStatement;
    // Typing the statement out takes hundreds of presses on a remote.
    if (RemoteFocusAdapter.isEnabledOf(context)) {
      return _buildDialog(
        title: appLocalizations.disclaimerAcknowledgeTitle,
        tip: appLocalizations.disclaimerAcknowledgeTip,
        statement: statement,
        canConfirm: _acknowledged,
        confirmation: generateGroup([
          ListItem.checkbox(
            title: Text(appLocalizations.disclaimerAcknowledgeLabel),
            value: _acknowledged,
            onChanged: (value) {
              setState(() => _acknowledged = value ?? false);
            },
          ),
        ]),
      );
    }
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _controller,
      builder: (context, value, _) {
        final restatement = _Restatement.of(value, statement);
        return _buildDialog(
          title: appLocalizations.disclaimerRestateTitle,
          tip: appLocalizations.disclaimerRestateTip,
          statement: statement,
          canConfirm: restatement == _Restatement.complete,
          confirmation: FilledInputTheme(
            borderRadius: AppRadius.lg,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: TextField(
              controller: _controller,
              minLines: 3,
              maxLines: null,
              decoration: InputDecoration(
                hintText: appLocalizations.disclaimerRestateHint,
                errorText: restatement == _Restatement.diverged
                    ? appLocalizations.disclaimerRestateMismatch
                    : null,
              ),
            ),
          ),
        );
      },
    );
  }
}
