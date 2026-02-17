import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';

class CommentInputWidget extends StatefulWidget {
  final String hintText;
  final VoidCallback onSubmit;
  final bool isLoading;
  final TextEditingController? controller;
  final FocusNode? focusNode;

  const CommentInputWidget({
    super.key,
    this.hintText = 'Add a comment...',
    required this.onSubmit,
    this.isLoading = false,
    this.controller,
    this.focusNode,
  });

  @override
  State<CommentInputWidget> createState() => _CommentInputWidgetState();
}

class _CommentInputWidgetState extends State<CommentInputWidget> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  late ValueNotifier<bool> _isEmptyNotifier;
  bool _shouldDisposeController = false;
  bool _shouldDisposeFocusNode = false;

  @override
  void initState() {
    super.initState();

    if (widget.controller != null) {
      _controller = widget.controller!;
      _shouldDisposeController = false;
    } else {
      _controller = TextEditingController();
      _shouldDisposeController = true;
    }

    if (widget.focusNode != null) {
      _focusNode = widget.focusNode!;
      _shouldDisposeFocusNode = false;
    } else {
      _focusNode = FocusNode();
      _shouldDisposeFocusNode = true;
    }

    _isEmptyNotifier = ValueNotifier(_controller.text.trim().isEmpty);
    _controller.addListener(_updateEmptyState);
  }

  void _updateEmptyState() {
    _isEmptyNotifier.value = _controller.text.trim().isEmpty;
  }

  @override
  void dispose() {
    _controller.removeListener(_updateEmptyState);
    if (_shouldDisposeController) {
      _controller.dispose();
    }
    if (_shouldDisposeFocusNode) {
      _focusNode.dispose();
    }
    _isEmptyNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authUserProfile = context.read<ProfileBloc>().state.profile;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).dividerColor,
            width: 0.5,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          child: Row(
            crossAxisAlignment: .end,
            spacing: 8,
            children: [
              CircleAvatar(
                radius: 15,
                backgroundImage: CachedNetworkImageProvider(
                  authUserProfile?.profileImageUrl ?? '',
                ),
              ),
              Expanded(
                child: CupertinoTextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  placeholder: widget.hintText,
                  maxLines: 4,
                  minLines: 1,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              SizedBox(
                width: 30,
                height: 30,
                child: Center(
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _isEmptyNotifier,
                    builder: (context, isEmpty, child) {
                      return CupertinoButton(
                        padding: EdgeInsets.zero,
                        minSize: 0,
                        onPressed: isEmpty || widget.isLoading
                            ? null
                            : widget.onSubmit,
                        child: widget.isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 1,
                                ),
                              )
                            : Icon(
                                CupertinoIcons.chevron_right_circle_fill,
                                size: 32,
                                color: isEmpty
                                    ? CupertinoColors.systemGrey
                                    : Theme.of(context).primaryColor,
                              ),
                      );
                    },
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
