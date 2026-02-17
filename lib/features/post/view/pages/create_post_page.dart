import 'dart:collection';
import 'dart:developer';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:input_tagger/input_tagger.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/core/utils/picker.dart';
import 'package:naija_impact/features/post/model/post_media_model.dart';
import 'package:naija_impact/features/post/model/post_model.dart';
import 'package:naija_impact/features/post/view/widgets/player_container.dart';
import 'package:naija_impact/features/post/view_model/create_post_bloc/create_post_bloc.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';

@RoutePage()
class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key, this.post});
  final PostModel? post;

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  late final CreatePostBloc _createPostBloc;
  final taggerController = InputTaggerController();
  final List<PlatformFile> _selectedFiles = [];
  final List<PostMediaModel> _existingMedia = [];
  final List<PostMediaModel> _removedMedia = [];
  bool _isContentEmpty = true;

  bool get _isEditMode => widget.post != null;

  final String _userName = authProfileNotifier.value?.fullname ?? '';
  final String _userProfession = authProfileNotifier.value?.profession ?? '';
  final String? _userProfileImage = authProfileNotifier.value?.profileImageUrl;

  @override
  void initState() {
    super.initState();
    _createPostBloc = getIt<CreatePostBloc>();
    taggerController.addListener(_onContentChanged);

    // Prefill data if editing an existing post
    if (_isEditMode) {
      final post = widget.post!;
      // Set the content text
      taggerController.text = post.content;
      _isContentEmpty = post.content.trim().isEmpty;
      // Load existing media
      _existingMedia.addAll(post.medias);
    }
  }

  void _onContentChanged() {
    final isEmpty = taggerController.text.trim().isEmpty;
    if (_isContentEmpty != isEmpty) {
      setState(() {
        _isContentEmpty = isEmpty;
      });
    }
  }

  @override
  void dispose() {
    taggerController.removeListener(_onContentChanged);
    taggerController.dispose();
    super.dispose();
  }

  Future<void> _pickFiles() async {
    if (_selectedFiles.any(_isVideoFile)) {
      setState(_selectedFiles.clear);
    }
    final result = await pickFiles(
      FileType.image,
    );
    if (result != null) {
      setState(() {
        _selectedFiles.addAll(result.files);
      });
    }
  }

  Future<void> _pickVideos() async {
    if (_selectedFiles.any((file) => !_isVideoFile(file))) {
      setState(_selectedFiles.clear);
    }
    final result = await pickFiles(
      FileType.video,
    );
    if (result != null) {
      setState(() {
        _selectedFiles.addAll(result.files);
      });
    }
  }

  void _removeFile(PlatformFile file) {
    setState(() {
      _selectedFiles.remove(file);
    });
  }

  void _removeExistingMedia(PostMediaModel media) {
    setState(() {
      _existingMedia.remove(media);
      _removedMedia.add(media);
    });
  }

  bool _isVideoFile(PlatformFile file) {
    final ext = file.extension?.toLowerCase() ?? '';
    return ['mp4', 'mov', 'avi', 'mkv', 'webm', '3gp'].contains(ext);
  }

  void _onPostTap() {
    final content = taggerController.text.trim();
    log('CreatePostPage: Content text: "$content"');
    log('CreatePostPage: Tags: ${taggerController.tags.toList()}');

    // Validate content or media
    if (content.isEmpty) {
      AppSnackBar.showFailureSnackBar(
        context,
        'Please add some content or media to your post',
      );
      return;
    }

    // Get hashtags (without # prefix)
    final hashtags = taggerController.tags
        .where((tag) => tag.triggerCharacter == '#')
        .map((tag) => tag.text.toLowerCase())
        .toSet()
        .toList();

    // Get mentions (without @ prefix)
    final mentions = taggerController.tags
        .where((tag) => tag.triggerCharacter == '@')
        .map((tag) => tag.text)
        .toSet()
        .toList();

    log('CreatePostPage: Hashtags: $hashtags');
    log('CreatePostPage: Mentions: $mentions');

    // Convert PlatformFiles to Files
    final mediaFiles = _selectedFiles
        .where((f) => f.path != null)
        .map((f) => File(f.path!))
        .toList();

    // Get current user ID
    final userId = authProfileNotifier.value?.id;
    log('CreatePostPage: User ID: $userId');

    if (userId == null) {
      AppSnackBar.showFailureSnackBar(
        context,
        'Please log in to create a post',
      );
      return;
    }

    log(
      'CreatePostPage: Dispatching ${_isEditMode ? "UpdatePost" : "CreatePost"}Event...',
    );

    if (_isEditMode) {
      // Build removed media data for the handler
      final removedMediasData = _removedMedia
          .map(
            (m) => {
              'id': m.id,
              'media_url': m.mediaUrl,
              if (m.thumbnailUrl != null) 'thumbnail_url': m.thumbnailUrl!,
            },
          )
          .toList();

      // Update the post
      _createPostBloc.add(
        CreatePostEvent.updatePost(
          postId: widget.post!.id,
          data: HashMap.from({
            'content': content,
          }),
          mediaFiles: mediaFiles.isEmpty ? null : mediaFiles,
          hashtags: hashtags.isEmpty ? null : hashtags,
          mentions: mentions.isEmpty ? null : mentions,
          removedMedias: removedMediasData.isEmpty ? null : removedMediasData,
        ),
      );
    } else {
      // Create the post
      _createPostBloc.add(
        CreatePostEvent.createPost(
          data: HashMap.from({
            'content': content,
            'post_type': 'post',
            'user_id': userId,
          }),
          mediaFiles: mediaFiles.isEmpty ? null : mediaFiles,
          hashtags: hashtags.isEmpty ? null : hashtags,
          mentions: mentions.isEmpty ? null : mentions,
        ),
      );
    }

    log('CreatePostPage: Event dispatched, navigating back...');

    // Navigate back
    context.router.maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accentColor = colorScheme.primary;

    return BlocListener<CreatePostBloc, CreatePostState>(
      bloc: _createPostBloc,
      listener: (context, state) {
        state.maybeWhen(
          failure: (message) {
            AppSnackBar.showFailureSnackBar(context, message);
          },
          orElse: () {},
        );
      },
      child: Scaffold(
        appBar: CupertinoNavigationBar(
          backgroundColor: CupertinoTheme.of(context).barBackgroundColor,

          previousPageTitle: 'back',
          middle: Text(
            _isEditMode ? 'Edit Post' : 'Create Post',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 17,
              color: colorScheme.onSurface,
            ),
          ),
          trailing: CupertinoButton(
            sizeStyle: CupertinoButtonSize.small,
            padding: EdgeInsets.zero,
            onPressed: _isContentEmpty ? null : _onPostTap,
            child: Text(
              _isEditMode ? 'Update' : 'Post',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: _isContentEmpty
                    ? colorScheme.onSurfaceVariant.withOpacity(0.5)
                    : accentColor,
                fontWeight: FontWeight.w400,
                fontSize: 17,
                letterSpacing: -.43,
              ),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  // color: colorScheme.surface,
                  border: Border.all(width: .3, color: theme.dividerColor),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: accentColor,
                          child: CircleAvatar(
                            radius: 18,
                            backgroundColor:
                                colorScheme.surfaceContainerHighest,
                            backgroundImage: _userProfileImage != null
                                ? CachedNetworkImageProvider(_userProfileImage!)
                                : null,
                            child: _userProfileImage == null
                                ? Icon(
                                    Icons.person,
                                    color: colorScheme.onSurfaceVariant,
                                    size: 20,
                                  )
                                : null,
                          ),
                        ),
                        const SizedBox(width: 7),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _userName,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: colorScheme.onSurface,
                              ),
                            ),
                            Text(
                              _userProfession,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    InputTagger(
                      controller: taggerController,
                      overlay: const SizedBox.shrink(),
                      onSearch: (query, triggerCharacter) {
                        // TODO: Implement search for mentions autocomplete
                      },
                      builder: (context, textFieldKey) {
                        return TextField(
                          key: textFieldKey,
                          controller: taggerController,
                          maxLines: null,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(1000),
                          ],
                          minLines: 6,
                          keyboardType: TextInputType.multiline,
                          decoration: InputDecoration(
                            hintText:
                                "What's on your mind? Share your thoughts, ideas or updates...",
                            hintStyle: theme.textTheme.bodyLarge?.copyWith(
                              color: colorScheme.onSurfaceVariant.withValues(
                                alpha: 0.5,
                              ),
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                            filled: false,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                          ),
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: colorScheme.onSurface,
                          ),
                        );
                      },
                      triggerCharacterAndStyles: const {
                        '@': TextStyle(color: Colors.blue),
                        '#': TextStyle(color: Colors.green),
                      },
                      tagTextFormatter: (id, tag, triggerCharacter) {
                        return '$triggerCharacter$tag';
                      },
                    ),
                    const SizedBox(height: 8),
                    if (_existingMedia.isNotEmpty || _selectedFiles.isNotEmpty)
                      GridView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 1.5,
                            ),
                        itemCount:
                            _existingMedia.length + _selectedFiles.length,
                        itemBuilder: (context, index) {
                          // Show existing media first, then new files
                          if (index < _existingMedia.length) {
                            final media = _existingMedia[index];
                            final isVideo = media.mediaType == 'video';
                            return Stack(
                              children: [
                                Positioned.fill(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: isVideo
                                        ? (media.thumbnailUrl != null
                                              ? CachedNetworkImage(
                                                  imageUrl: media.thumbnailUrl!,
                                                  fit: BoxFit.cover,
                                                  placeholder: (context, url) =>
                                                      Container(
                                                        color: colorScheme
                                                            .surfaceContainerHighest,
                                                        child: const Center(
                                                          child:
                                                              CupertinoActivityIndicator(),
                                                        ),
                                                      ),
                                                )
                                              : Container(
                                                  color: colorScheme
                                                      .surfaceContainerHighest,
                                                  child: const Icon(
                                                    Icons.videocam,
                                                  ),
                                                ))
                                        : CachedNetworkImage(
                                            imageUrl: media.mediaUrl,
                                            fit: BoxFit.cover,
                                            placeholder: (context, url) =>
                                                Container(
                                                  color: colorScheme
                                                      .surfaceContainerHighest,
                                                  child: const Center(
                                                    child:
                                                        CupertinoActivityIndicator(),
                                                  ),
                                                ),
                                          ),
                                  ),
                                ),
                                // Video indicator overlay
                                if (isVideo)
                                  Positioned(
                                    bottom: 8,
                                    left: 8,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black54,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Icon(
                                        Icons.play_arrow,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: GestureDetector(
                                    onTap: () => _removeExistingMedia(media),
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: colorScheme.error,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.close,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          } else {
                            // New files (local)
                            final fileIndex = index - _existingMedia.length;
                            final file = _selectedFiles[fileIndex];
                            final isVideo = _isVideoFile(file);
                            return Stack(
                              children: [
                                Positioned.fill(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: isVideo
                                        ? PlayerContainer(
                                            file: File(file.xFile.path),
                                          )
                                        : Image.file(
                                            File(file.path!),
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: GestureDetector(
                                    onTap: () => _removeFile(file),
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: colorScheme.error,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.close,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }
                        },
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    CupertinoButton.tinted(
                      onPressed: _pickFiles,
                      sizeStyle: CupertinoButtonSize.small,
                      child: Row(
                        children: [
                          Icon(
                            NaijaImpactIcons.camera,
                            color: accentColor,
                            size: 17,
                          ),
                          2.toSizedBoxHorizontal,
                          Text(
                            'Add Photo',
                            style: TextStyle(
                              color: accentColor,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -.23,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    CupertinoButton.tinted(
                      onPressed: _pickVideos,
                      sizeStyle: CupertinoButtonSize.small,
                      child: Row(
                        children: [
                          Icon(
                            NaijaImpactIcons.videoRecorder,
                            color: accentColor,
                            size: 17,
                          ),
                          2.toSizedBoxHorizontal,
                          Text(
                            'Add Video',
                            style: TextStyle(
                              color: accentColor,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -.23,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
