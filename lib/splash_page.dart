import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/features/auth/view_model/auth_check_bloc/auth_check_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:naija_impact/r.dart';

@Preview(group: 'splash', name: 'splash-page')
Widget showPreview() {
  return const SplashPage();
}

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        context.read<AuthCheckBloc>().add(const AuthCheckEvent.checkAuth());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              AssetIcons.logo,
              height: 100,
              width: 100,
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.appName,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
            const SizedBox(height: 86),
            CupertinoActivityIndicator(
              radius: 25,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ],
        ),
      ),
    );
  }
}
