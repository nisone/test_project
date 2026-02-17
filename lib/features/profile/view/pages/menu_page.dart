// import 'dart:async';

import 'dart:async';
import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/theme/theme_cubit.dart';
import 'package:naija_impact/core/theme/theme_state.dart';
import 'package:naija_impact/features/auth/view_model/auth_bloc/auth_bloc.dart';
import 'package:naija_impact/features/auth/view_model/auth_check_bloc/auth_check_bloc.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

@RoutePage()
class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  bool _notificationsEnabled = true;
  bool _isTogglingNotification = false;
  bool _isDeletingAccount = false;

  @override
  void initState() {
    super.initState();
    // Check initial notification status
    unawaited(_checkInitialNotificationStatus());
  }

  Future<void> _checkInitialNotificationStatus() async {
    try {
      // Check if user has opted in to push notifications
      final optedIn = OneSignal.User.pushSubscription.optedIn ?? false;
      if (mounted) {
        setState(() {
          _notificationsEnabled = optedIn;
        });
      }
    } catch (e) {
      // Handle error gracefully
      log('Error checking notification status: $e');
    }
  }

  Future<void> _handleNotificationToggle(bool value) async {
    // Prevent multiple simultaneous toggle attempts
    if (_isTogglingNotification) return;

    _isTogglingNotification = true;
    final previousValue = _notificationsEnabled;

    try {
      // Optimistically update UI
      setState(() {
        _notificationsEnabled = value;
      });

      if (value) {
        // Request permission and opt in to push notifications
        final hasPermission = await OneSignal.Notifications.requestPermission(
          true,
        );

        if (hasPermission) {
          // Opt in to push notifications
          unawaited(OneSignal.User.pushSubscription.optIn());
        } else {
          // Permission denied, revert state
          if (mounted) {
            setState(() {
              _notificationsEnabled = false;
            });
            _showPermissionDeniedDialog();
          }
        }
      } else {
        // Opt out of push notifications (doesn't revoke OS permission, just unsubscribes)
        unawaited(OneSignal.User.pushSubscription.optOut());
      }
    } catch (e) {
      // Revert to previous state on error
      if (mounted) {
        setState(() {
          _notificationsEnabled = previousValue;
        });
      }
      // Handle error gracefully
      log('Error toggling notification: $e');
      // Show user-friendly error message
      if (mounted) {
        unawaited(
          showCupertinoDialog(
            context: context,
            builder: (context) => CupertinoAlertDialog(
              title: const Text('Error'),
              content: const Text(
                'Failed to update notification settings. Please try again.',
              ),
              actions: [
                CupertinoDialogAction(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'),
                ),
              ],
            ),
          ),
        );
      }
    } finally {
      _isTogglingNotification = false;
    }
  }

  void _showPermissionDeniedDialog() {
    unawaited(
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: const Text('Permission Required'),
          content: const Text(
            'Notification permission is required. Please enable it in your device settings.',
          ),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = context.l10n;
    final authUserProfile = context.read<ProfileBloc>().state.profile;

    return Scaffold(
      // backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CupertinoNavigationBar(
        backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
        previousPageTitle: l10n.backButtonLabel,

        middle: Text(
          l10n.menuTitle,
          style:
              theme.textTheme.headlineSmall?.copyWith(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ) ??
              TextStyle(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
      body: CupertinoListSection.insetGrouped(
        dividerMargin: 20,
        backgroundColor: colorScheme.surface,
        decoration: BoxDecoration(color: colorScheme.surfaceContainerLow),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        children: [
          _MenuTile(
            title: l10n.menuProfileTitle,
            subtitle: l10n.menuProfileSubtitle,
            icon: NaijaImpactIcons.profile,
            onTap: () {
              context.router.push(
                ProfileRoute(userNameOrUserId: authUserProfile?.username ?? ''),
              );
            },
          ),
          _MenuTile(
            title: l10n.menuWalletTitle,
            subtitle: l10n.menuWalletSubtitle,
            icon: NaijaImpactIcons.wallet,
            onTap: () {
              context.router.push(
                const WalletRoute(),
              );
            },
          ),
          _MenuTile(
            title: l10n.menuHelpTitle,
            subtitle: l10n.menuHelpSubtitle,
            icon: NaijaImpactIcons.help,
            onTap: () {},
          ),
          _MenuTile(
            title: l10n.menuNotificationsTitle,
            subtitle: l10n.menuNotificationsSubtitle,
            icon: NaijaImpactIcons.notificationBell,
            hasSwitch: true,
            switchValue: _notificationsEnabled,
            onSwitchChanged: _handleNotificationToggle,
            onTap: () {
              context.router.push(
                const NotificationRoute(),
              );
            },
          ),
          BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, state) {
              return _MenuTile(
                title: l10n.menuThemeTitle,
                subtitle: l10n.menuThemeSubtitle,
                icon: !state.isDarkMode
                    ? CupertinoIcons.moon
                    : CupertinoIcons.sun_max,
                hasSwitch: true,
                switchValue: state.isDarkMode,
                onSwitchChanged: (value) {
                  context.read<ThemeCubit>().setTheme(isDark: value);
                },
                onTap: () {},
              );
            },
          ),
          CupertinoFormRow(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: CupertinoButton(
                  sizeStyle: CupertinoButtonSize.small,
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    _showLogoutConfirmation(context);
                  },
                  child: const Text(
                    'Log out',
                    style: TextStyle(fontSize: 17),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 50),
            child: CupertinoFormRow(
              child: Center(
                child: CupertinoButton(
                  sizeStyle: CupertinoButtonSize.small,
                  padding: EdgeInsets.zero,
                  onPressed: _isDeletingAccount
                      ? null
                      : () {
                          _showDeleteAccountConfirmationModalSheet(context);
                        },
                  child: Text(
                    'Delete Account',
                    style: TextStyle(
                      fontSize: 17,
                      color: _isDeletingAccount
                          ? theme.colorScheme.error.withValues(alpha: 0.5)
                          : theme.colorScheme.error,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      // Menu items container
      // Container(
      //   margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      //   decoration: BoxDecoration(
      //     color: colorScheme.surface,
      //     borderRadius: BorderRadius.circular(12),
      //     border: Border.all(
      //       color: theme.dividerColor,
      //     ),
      //   ),
      //   child: Column(
      //     children: [
      //       // My Profile
      //       _MenuListItem(
      //         icon: NaijaImpactIcons.profile,
      //         title: l10n.menuProfileTitle,
      //         subtitle: l10n.menuProfileSubtitle,
      //         onTap: () {
      //           context.router.push(const ProfileRoute());
      //         },
      //       ),
      //       Divider(
      //         height: 1,
      //         indent: 56,
      //         color: theme.dividerColor,
      //       ),
      //       // Wallet
      //       _MenuListItem(
      //         icon: NaijaImpactIcons.wallet,
      //         title: l10n.menuWalletTitle,
      //         subtitle: l10n.menuWalletSubtitle,
      //         onTap: () {
      //           // TODO: Navigate to wallet page
      //         },
      //       ),
      //       Divider(
      //         height: 1,
      //         indent: 56,
      //         color: theme.dividerColor,
      //       ),
      //       // Help Center
      //       _MenuListItem(
      //         icon: NaijaImpactIcons.help,
      //         title: l10n.menuHelpTitle,
      //         subtitle: l10n.menuHelpSubtitle,
      //         onTap: () {
      //           // TODO: Navigate to help center page
      //         },
      //       ),
      //       Divider(
      //         height: 1,
      //         indent: 56,
      //         color: theme.dividerColor,
      //       ),
      //       // Notifications Toggle
      //       _MenuToggleItem(
      //         icon: NaijaImpactIcons.notificationBell,
      //         title: l10n.menuNotificationsTitle,
      //         subtitle: l10n.menuNotificationsSubtitle,
      //         value: _notificationsEnabled,
      //         onChanged: (value) {
      //           setState(() {
      //             _notificationsEnabled = value;
      //           });
      //           // TODO: Implement notifications logic
      //         },
      //       ),
      //       Divider(
      //         height: 1,
      //         indent: 56,
      //         color: theme.dividerColor,
      //       ),
      //       // Dark and Light mode Toggle
      //       BlocBuilder<ThemeCubit, ThemeState>(
      //         builder: (context, state) {
      //           // ON = Light Mode (as per user requirement)
      //           final isLightMode = !state.isDarkMode;
      //           return _MenuToggleItem(
      //             icon: NaijaImpactIcons.funding,
      //             title: l10n.menuThemeTitle,
      //             subtitle: l10n.menuThemeSubtitle,
      //             value: isLightMode,
      //             onChanged: (value) {
      //               // value is true when toggle is ON (light mode)
      //               context.read<ThemeCubit>().setTheme(isDark: !value);
      //             },
      //           );
      //         },
      //       ),
      //       const Divider(
      //         height: 1,
      //         thickness: 1,
      //         indent: 16,
      //         endIndent: 16,
      //       ),
      //       // Log out button
      // GestureDetector(
      //   onTap: () => _showLogoutConfirmation(context),
      //   child: Container(
      //     height: 50,
      //     width: double.infinity,
      //     padding: const EdgeInsets.symmetric(horizontal: 16),
      //     alignment: Alignment.center,
      //     child: Text(
      //       l10n.menuLogout,
      //       style: TextStyle(
      //         color: colorScheme.primary,
      //         fontSize: 17,
      //         fontWeight: FontWeight.w400,
      //       ),
      //     ),
      //   ),
      // ),
      //       const Divider(
      //         height: 1,
      //         thickness: 1,
      //         indent: 16,
      //         endIndent: 16,
      //       ),
      //       // Delete app button
      //       GestureDetector(
      //         onTap: () => _showDeleteAccountConfirmation(context),
      //         child: Container(
      //           height: 50,
      //           width: double.infinity,
      //           padding: const EdgeInsets.symmetric(horizontal: 16),
      //           alignment: Alignment.center,
      //           child: Text(
      //             l10n.menuDeleteApp,
      //             style: TextStyle(
      //               color: colorScheme.error,
      //               fontSize: 17,
      //               fontWeight: FontWeight.w400,
      //             ),
      //           ),
      //         ),
      //       ),
      //       const Spacer(),
      //     ],
      //   ),
      // ),
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = context.l10n;

    unawaited(
      showModalBottomSheet<void>(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return SafeArea(
            child: Container(
              margin: const EdgeInsets.all(8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Text(
                            l10n.confirmationTitle,
                            style: TextStyle(
                              color: colorScheme.onSurface.withValues(
                                alpha: 0.6,
                              ),
                              fontSize: 17,
                              letterSpacing: -.43,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Divider(
                          height: 1,
                          color: theme.dividerColor,
                        ),
                        CupertinoButton(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          onPressed: () async {
                            Navigator.of(context).pop();
                            await _performLogout();
                          },
                          child: Text(
                            l10n.menuLogout,
                            style: TextStyle(
                              color: colorScheme.error,
                              fontSize: 17,
                              letterSpacing: -.43,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: CupertinoButton(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        l10n.cancelButton,
                        style: TextStyle(
                          color: colorScheme.primary,
                          fontSize: 17,
                          letterSpacing: -.43,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showDeleteAccountConfirmationModalSheet(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = context.l10n;

    unawaited(
      showModalBottomSheet<void>(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (modalContext) {
          return SafeArea(
            child: Container(
              margin: const EdgeInsets.all(8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Text(
                            'Are you sure?',
                            style: TextStyle(
                              color: colorScheme.onSurface.withValues(
                                alpha: 0.6,
                              ),
                              fontSize: 17,
                              letterSpacing: -.43,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Divider(
                          height: 1,
                          color: theme.dividerColor,
                        ),
                        CupertinoButton(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          onPressed: () async {
                            Navigator.of(modalContext).pop();
                            _showDeleteAccountConfirmation(context);
                          },
                          child: Text(
                            'Delete Account',
                            style: TextStyle(
                              color: colorScheme.error,
                              fontSize: 17,
                              letterSpacing: -.43,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: CupertinoButton(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        l10n.cancelButton,
                        style: TextStyle(
                          color: colorScheme.primary,
                          fontSize: 17,
                          letterSpacing: -.43,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showDeleteAccountConfirmation(BuildContext context) {
    final l10n = context.l10n;

    unawaited(
      showCupertinoDialog<void>(
        context: context,
        builder: (dialogContext) => CupertinoAlertDialog(
          title: Text(l10n.deleteAccountTitle),
          content: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(l10n.deleteAccountMessage),
          ),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.cancelButton),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              onPressed: () {
                Navigator.of(dialogContext).pop();
                _performDeleteAccount(context);
              },
              child: Text(l10n.deleteAccountButton),
            ),
          ],
        ),
      ),
    );
  }

  void _performDeleteAccount(BuildContext context) {
    final l10n = context.l10n;

    setState(() {
      _isDeletingAccount = true;
    });

    // Show loading dialog
    unawaited(
      showCupertinoDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => PopScope(
          canPop: false,
          child: CupertinoAlertDialog(
            title: Text(l10n.deleteAccountTitle),
            content: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CupertinoActivityIndicator(),
                const SizedBox(width: 12),
                Text(l10n.deleteAccountLoading),
              ],
            ),
          ),
        ),
      ),
    );

    context.read<AuthBloc>().add(
      AuthEvent.deleteUserAccount(
        onSuccess: () {
          // Dismiss loading dialog
          if (mounted) {
            Navigator.of(context).pop();
            setState(() {
              _isDeletingAccount = false;
            });

            // Show success dialog
            unawaited(
              showCupertinoDialog<void>(
                context: context,
                barrierDismissible: false,
                builder: (dialogContext) => CupertinoAlertDialog(
                  title: const Text('Success'),
                  content: Text(l10n.deleteAccountSuccess),
                  actions: [
                    CupertinoDialogAction(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        context.read<AuthCheckBloc>().add(
                          const AuthCheckEvent.signedOut(),
                        );
                      },
                      child: const Text('OK'),
                    ),
                  ],
                ),
              ),
            );
          }
        },
        onFailure: (error) {
          // Dismiss loading dialog and show error
          if (mounted) {
            Navigator.of(context).pop();
            setState(() {
              _isDeletingAccount = false;
            });

            unawaited(
              showCupertinoDialog<void>(
                context: context,
                builder: (dialogContext) => CupertinoAlertDialog(
                  title: const Text('Error'),
                  content: Text(l10n.deleteAccountError),
                  actions: [
                    CupertinoDialogAction(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }

  Future<void> _performLogout() async {
    context.read<AuthCheckBloc>().add(const AuthCheckEvent.signedOut());
  }
}

class _MenuTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final bool? hasSwitch;
  final bool? switchValue;
  final void Function(bool)? onSwitchChanged;
  const _MenuTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    this.hasSwitch = false,
    this.switchValue,
    this.onSwitchChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoFormRow(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      prefix: Card(
        elevation: 0,
        color: Theme.of(context).colorScheme.primary.withValues(alpha: .1),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Icon(
              icon,
            ),
          ),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.only(left: 10, right: 0),
        title: Text(title),
        onTap: onTap,
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.grey),
        ),
        trailing: hasSwitch ?? false
            ? CupertinoSwitch(value: switchValue!, onChanged: onSwitchChanged)
            : Icon(
                CupertinoIcons.chevron_right,
                size: 17,
                fontWeight: FontWeight.w700,
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.3),
              ),
      ),
    );
  }
}
