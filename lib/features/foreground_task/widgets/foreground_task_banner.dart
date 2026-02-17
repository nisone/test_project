import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/features/foreground_task/bloc/foreground_task_banner_bloc.dart';
import 'package:naija_impact/features/foreground_task/models/foreground_task_status.dart';

class ForegroundTaskBanner extends StatelessWidget {
  const ForegroundTaskBanner({
    super.key,
    this.type,
  });

  /// If provided, only shows status updates for this specific type.
  /// If null, shows all status updates.
  final BannerType? type;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForegroundTaskBannerBloc, ForegroundTaskBannerState>(
      builder: (context, state) {
        if (!state.isVisible || state.statusData == null) {
          return const SizedBox.shrink();
        }

        final status = state.statusData!;

        // Filter by type if specified
        if (type != null && status.type != type) {
          return const SizedBox.shrink();
        }
        final showRetryButton = status.status == 'failure';
        final showProgressBar = status.status == 'progress';

        final theme = Theme.of(context);
        final isDark = theme.brightness == Brightness.dark;
        final background = isDark
            ? theme.colorScheme.surfaceContainerHigh.withValues(alpha: 0.97)
            : CupertinoTheme.of(context).barBackgroundColor;
        final onSurface = theme.colorScheme.onSurface;

        return Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            height: 40,
            decoration: BoxDecoration(
              color: background,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    status.message,
                    style: TextStyle(color: onSurface),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (showRetryButton)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.repeat, color: onSurface),
                        onPressed: () {
                          context
                              .read<ForegroundTaskBannerBloc>()
                              .add(const ForegroundTaskBannerEvent.retryTask());
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.close, color: onSurface),
                        onPressed: () {
                          context.read<ForegroundTaskBannerBloc>().add(
                                const ForegroundTaskBannerEvent.hideBanner(),
                              );
                        },
                      ),
                    ],
                  ),
                if (showProgressBar)
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      value: status.progress,
                      backgroundColor: onSurface.withValues(alpha: 0.3),
                      valueColor: AlwaysStoppedAnimation<Color>(onSurface),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
