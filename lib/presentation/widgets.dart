import 'package:cupertino_ui/cupertino_ui.dart';

import 'app_theme.dart';

/// 主ボタン(丸型・高さ50)。補助は [secondary] で枠線のみ。
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.secondary = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool secondary;

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(9999));
    final child = Text(
      label,
      style: TextStyle(
        fontWeight: FontWeight.w700,
        color: secondary ? AppColors.ink : CupertinoColors.white,
      ),
    );
    return SizedBox(
      width: double.infinity,
      height: AppSpacing.buttonHeight,
      child: secondary
          ? DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: radius,
                border: Border.all(color: AppColors.line, width: 1.5),
              ),
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                borderRadius: radius,
                onPressed: onPressed,
                child: child,
              ),
            )
          : CupertinoButton(
              padding: EdgeInsets.zero,
              color: AppColors.primary,
              borderRadius: radius,
              onPressed: onPressed,
              child: child,
            ),
    );
  }
}

/// 状態を示す小さなチップ。色だけでなくマーク(先頭の記号)でも伝える。
class StatusChip extends StatelessWidget {
  const StatusChip(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.accentBg,
        borderRadius: BorderRadius.all(Radius.circular(9999)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Text(
          text,
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
