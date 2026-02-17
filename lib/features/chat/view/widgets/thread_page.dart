import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/theme/theme.dart';
import 'package:naija_impact/features/chat/view/widgets/app_stream_thread_header.dart';
import 'package:naija_impact/r.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class ThreadPage extends StatefulWidget {
  const ThreadPage({
    super.key,
    required this.parent,
  });

  final Message parent;

  @override
  State<ThreadPage> createState() => _ThreadPageState();
}

class _ThreadPageState extends State<ThreadPage> {
  late final StreamMessageInputController _messageInputController;

  // Cache SVG widgets to avoid re-parsing on every build
  static final _idleSendButton = SvgPicture.asset(
    AssetIcons.sendChat,
    colorFilter: const ColorFilter.mode(
      CupertinoColors.systemGrey,
      BlendMode.srcIn,
    ),
  );
  static final _activeSendButton = SvgPicture.asset(
    AssetIcons.sendChat,
    colorFilter: ColorFilter.mode(
      isDarkMode.value ? darkColorScheme.primary : lightColorScheme.primary,
      BlendMode.srcIn,
    ),
  );

  @override
  void initState() {
    super.initState();
    _messageInputController = StreamMessageInputController(
      message: Message(parentId: widget.parent.id),
    );
  }

  @override
  void dispose() {
    _messageInputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppStreamThreadHeader(
        parent: widget.parent,
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: StreamMessageListView(
              parentMessage: widget.parent,
            ),
          ),
          StreamMessageInput(
            messageInputController: _messageInputController,
            sendButtonLocation: SendButtonLocation.inside,
            actionsLocation: ActionsLocation.leftInside,
            idleSendIcon: _idleSendButton,
            activeSendIcon: _activeSendButton,
            showCommandsButton: false,
            enableVoiceRecording: true,
            maxLines: 3,
            minLines: 1,
            attachmentButtonBuilder: (context, attachmentButton) {
              return InkWell(
                onTap: attachmentButton.onPressed,
                child: SizedBox.square(
                  dimension: 36,
                  child: Container(
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color:
                            attachmentButton.color ?? const Color(0xffD0D5DD),
                        width: 1.6,
                        strokeAlign: BorderSide.strokeAlignCenter,
                        style: BorderStyle.solid,
                      ),
                      color: isDarkMode.value
                          ? const Color(0xff101828)
                          : Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.add_rounded,
                      size: 24,
                      color: attachmentButton.color ?? const Color(0xffD0D5DD),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
