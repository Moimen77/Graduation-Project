import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grauation_project/core/enums/faliure.dart';
import 'package:grauation_project/core/theme/app_colors.dart';

/// أنواع الـ SnackBar.
enum AppSnackType { success, error, warning, info }

class _SnackStyle {
  const _SnackStyle({
    required this.color,
    required this.tint,
    required this.icon,
    required this.title,
  });

  final Color color; // لون الأيقونة والشريط الجانبي
  final Color tint; // خلفية دايرة الأيقونة
  final IconData icon;
  final String title; // العنوان الافتراضي لو مبعتش واحد
}

const Map<AppSnackType, _SnackStyle> _styles = {
  AppSnackType.success: _SnackStyle(
    color: AppColors.success,
    tint: Color(0xFFD3F4EA),
    icon: Icons.check_circle_rounded,
    title: 'تمت العملية بنجاح',
  ),
  AppSnackType.error: _SnackStyle(
    color: AppColors.error,
    tint: Color(0xFFF9DEDC),
    icon: Icons.error_rounded,
    title: 'حدث خطأ',
  ),
  AppSnackType.warning: _SnackStyle(
    color: Color(0xFFC77700),
    tint: Color(0xFFFFEFD1),
    icon: Icons.warning_amber_rounded,
    title: 'تنبيه',
  ),
  AppSnackType.info: _SnackStyle(
    color: AppColors.primary,
    tint: AppColors.primaryContainer,
    icon: Icons.info_rounded,
    title: 'معلومة',
  ),
};

/// الاستخدام (مش محتاج context):
///   AppSnackBar.success('تم حفظ البيانات');
///   AppSnackBar.error('الباسورد غلط');
///   AppSnackBar.warning('النت ضعيف');
///   AppSnackBar.info('في تحديث جديد', actionLabel: 'تحديث', onAction: () {});
///   AppSnackBar.failure(failure); // من الـ Either بتاع الـ API
class AppSnackBar {
  const AppSnackBar._();

  static Future<void> success(String message, {String? title}) =>
      show(message: message, title: title, type: AppSnackType.success);

  static Future<void> error(String message, {String? title}) =>
      show(message: message, title: title, type: AppSnackType.error);

  static Future<void> warning(String message, {String? title}) =>
      show(message: message, title: title, type: AppSnackType.warning);

  static Future<void> info(
    String message, {
    String? title,
    String? actionLabel,
    VoidCallback? onAction,
  }) =>
      show(
        message: message,
        title: title,
        type: AppSnackType.info,
        actionLabel: actionLabel,
        onAction: onAction,
      );

  static Future<void> failure(Failure f) {
    final isConnection = f is NetworkFailure || f is TimeoutFailure;
    return show(
      message: f.message,
      type: isConnection ? AppSnackType.warning : AppSnackType.error,
      title: isConnection ? 'مشكلة في الاتصال' : null,
    );
  }

  static Future<void> show({
    required String message,
    String? title,
    AppSnackType type = AppSnackType.info,
    Duration? duration,
    String? actionLabel,
    VoidCallback? onAction,
    SnackPosition position = SnackPosition.TOP,
  }) async {
    // واحد بس يظهر في المرة
    if (Get.isSnackbarOpen) await Get.closeCurrentSnackbar();

    final style = _styles[type]!;

    Get.rawSnackbar(
      messageText: _SnackBody(
        style: style,
        title: title ?? style.title,
        message: message,
        actionLabel: actionLabel,
        onAction: onAction,
      ),
      backgroundColor: Colors.transparent,
      padding: EdgeInsets.zero,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      borderRadius: 16,
      snackPosition: position,
      maxWidth: 480, 
      duration: duration ??
          (type == AppSnackType.error
              ? const Duration(seconds: 5)
              : const Duration(seconds: 3)),
      animationDuration: const Duration(milliseconds: 350),
      forwardAnimationCurve: Curves.easeOutCubic,
      reverseAnimationCurve: Curves.easeInCubic,
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
    );
  }
}

class _SnackBody extends StatelessWidget {
  const _SnackBody({
    required this.style,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final _SnackStyle style;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Semantics(
      liveRegion: true,
      container: true,
      child: Material(
        color: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: style.color.withValues(alpha: 0.35),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: style.color.withValues(alpha: 0.18)),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 6, color: style.color),
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 6, 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: style.tint,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(style.icon, size: 26, color: style.color),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              style: text.titleSmall?.copyWith(
                                color: AppColors.navy,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              message,
                              style: text.bodySmall?.copyWith(
                                color: AppColors.ink,
                              ),
                            ),
                            if (actionLabel != null && onAction != null)
                              TextButton(
                                onPressed: () {
                                  Get.closeCurrentSnackbar();
                                  onAction!();
                                },
                                style: TextButton.styleFrom(
                                  foregroundColor: style.color,
                                  minimumSize: const Size(0, 40),
                                  padding: EdgeInsets.zero,
                                  alignment: AlignmentDirectional.centerStart,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(actionLabel!),
                              ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'إغلاق',
                        onPressed: () => Get.closeCurrentSnackbar(),
                        icon: const Icon(Icons.close_rounded, size: 22),
                        color: AppColors.muted,
                        constraints: const BoxConstraints(
                          minWidth: 40,
                          minHeight: 40,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}