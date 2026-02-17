import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/core/core.dart';
import 'package:naija_impact/core/ui_component/status_bar_icons.dart';
import 'package:naija_impact/features/auth/view_model/auth_check_bloc/auth_check_bloc.dart';

@Preview(group: 'Auth', name: 'Success page', size: Size(402, 874))
Widget successPagePreview() {
  return const SuccessPage();
}

@RoutePage()
class SuccessPage extends StatefulWidget {
  const SuccessPage({super.key});

  @override
  State<SuccessPage> createState() => _SuccessPageState();
}

class _SuccessPageState extends State<SuccessPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      context.read<AuthCheckBloc>().add(const AuthCheckEvent.checkAuth());
    });
  }

  @override
  Widget build(BuildContext context) {
    StatusBarIcons.setIconsColor(context);
    return Scaffold(
      body: Center(
        child: Icon(
          CupertinoIcons.checkmark_alt_circle_fill,
          size: 100,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
