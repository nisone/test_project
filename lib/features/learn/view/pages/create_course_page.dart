import 'dart:async';
import 'dart:collection';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/app_textfield.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/core/utils/picker.dart';
import 'package:naija_impact/features/learn/model/lms_course_category_model.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:naija_impact/features/learn/view_model/create_course_bloc/create_course_bloc.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';
import 'package:naija_impact/r.dart';

@RoutePage()
class CreateCoursePage extends StatefulWidget {
  const CreateCoursePage({super.key, this.course});
  final LmsCourseModel? course;

  @override
  State<CreateCoursePage> createState() => _CreateCoursePageState();
}

class _CreateCoursePageState extends State<CreateCoursePage> {
  late final CreateCourseBloc _createCourseBloc;
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _titleController = TextEditingController();
  final _categoryController = TextEditingController();
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _whatYouWillLearnController = TextEditingController();

  // Focus nodes
  final _categoryFocusNode = FocusNode();

  // Overlay
  final _categoryOverlayController = OverlayPortalController();
  final GlobalKey<State<StatefulWidget>> _categoryFieldKey = GlobalKey();

  // Selected values
  String? _selectedCategoryId;
  String? _selectedCategoryName;
  bool _isFree = false;

  // Cover Image
  File? _selectedCoverImage;
  String? _existingCoverImageUrl;

  // Video
  File? _selectedVideo;
  String? _existingVideoUrl;

  // What you will learn
  final List<String> _whatToLearnList = [];

  bool get _isEditMode => widget.course != null;

  @override
  void initState() {
    super.initState();
    _createCourseBloc = getIt<CreateCourseBloc>();
    _createCourseBloc.add(const CreateCourseEvent.clearValidationErrors());
    _createCourseBloc.add(const CreateCourseEvent.getCategories());

    _categoryFocusNode.addListener(_onCategoryFocusChanged);

    // Prefill data if editing
    if (_isEditMode) {
      final course = widget.course!;
      _titleController.text = course.title;
      _categoryController.text = course.courseCategoryName ?? '';
      _selectedCategoryId = course.categoryId;
      _selectedCategoryName = course.courseCategoryName;
      _amountController.text = course.amount.toStringAsFixed(0);
      _descriptionController.text = course.description ?? '';
      _isFree = course.isFree;
      _existingCoverImageUrl = course.coverImageUrl;
      _existingVideoUrl = course.videoUrl;
      _whatToLearnList.addAll(course.courseOutline ?? []);
    }
  }

  @override
  void dispose() {
    _categoryFocusNode.removeListener(_onCategoryFocusChanged);
    _titleController.dispose();
    _categoryController.dispose();
    _amountController.dispose();
    _descriptionController.dispose();
    _whatYouWillLearnController.dispose();
    _categoryFocusNode.dispose();
    super.dispose();
  }

  void _onCategoryFocusChanged() {
    if (_categoryFocusNode.hasFocus) {
      _categoryOverlayController.show();
    } else {
      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted && !_categoryFocusNode.hasFocus) {
          _categoryOverlayController.hide();
        }
      });
    }
  }

  void _selectCategory(LmsCourseCategoryModel category) {
    setState(() {
      _selectedCategoryId = category.id;
      _selectedCategoryName = category.name;
      _categoryController.text = category.name;
    });
    _categoryOverlayController.hide();
    _categoryFocusNode.unfocus();
    _createCourseBloc.add(CreateCourseEvent.validateCategory(category.name));
  }

  Future<void> _pickCoverImage() async {
    final result = await pickFiles(
      FileType.image,
      allowMultiple: false,
      compressionQuality: 85,
    );

    if (result != null && result.files.isNotEmpty) {
      final file = result.files.first;
      if (file.path != null) {
        setState(() {
          _selectedCoverImage = File(file.path!);
        });
      }
    }
  }

  Future<void> _pickVideo() async {
    final result = await pickFiles(
      FileType.video,
      allowMultiple: false,
    );

    if (result != null && result.files.isNotEmpty) {
      final file = result.files.first;
      if (file.path != null) {
        setState(() {
          _selectedVideo = File(file.path!);
        });
      }
    }
  }

  void _removeVideo() {
    setState(() {
      _selectedVideo = null;
      if (_isEditMode) {
        _existingVideoUrl = null;
      }
    });
  }

  void _addLearnItem() {
    final text = _whatYouWillLearnController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _whatToLearnList.add(text);
        _whatYouWillLearnController.clear();
      });
    }
  }

  void _removeLearnItem(int index) {
    setState(() {
      _whatToLearnList.removeAt(index);
    });
  }

  void _onSubmitPressed() {
    _createCourseBloc
      ..add(const CreateCourseEvent.setShowErrorMessage())
      // Trigger validation for all fields
      ..add(
        CreateCourseEvent.validateTitle(_titleController.text),
      )
      ..add(
        CreateCourseEvent.validateCategory(_categoryController.text),
      )
      ..add(
        CreateCourseEvent.validateAmount(
          amount: _amountController.text,
          isFree: _isFree,
        ),
      )
      ..add(
        CreateCourseEvent.validateDescription(_descriptionController.text),
      )
      ..add(
        CreateCourseEvent.validateCoverImage(
          hasImage:
              _selectedCoverImage != null || _existingCoverImageUrl != null,
        ),
      );

    // Check validations
    final isCategoryValid = _selectedCategoryId != null;
    final isCoverImageValid =
        _selectedCoverImage != null || _existingCoverImageUrl != null;
    final isFormValid = _formKey.currentState?.validate() ?? false;

    if (isFormValid && isCategoryValid && isCoverImageValid) {
      final userId = authProfileNotifier.value?.id;

      if (userId == null) {
        AppSnackBar.showFailureSnackBar(
          context,
          'Please log in to create a course',
        );
        return;
      }

      final data = HashMap<String, dynamic>.from({
        'title': _titleController.text.trim(),
        'category_id': _selectedCategoryId,
        'amount': _isFree
            ? 0.0
            : double.parse(_amountController.text.replaceAll(',', '')),
        'is_free': _isFree,
        'description': _descriptionController.text.trim(),
        'user_id': userId,
        'course_outline': _whatToLearnList,
      });

      if (_isEditMode) {
        // Determine removed media URLs
        String? removedCoverImageUrl;
        String? removedVideoUrl;

        if (_selectedCoverImage != null &&
            widget.course?.coverImageUrl != null) {
          removedCoverImageUrl = widget.course!.coverImageUrl;
        }

        if (_selectedVideo != null && widget.course?.videoUrl != null) {
          removedVideoUrl = widget.course!.videoUrl;
        } else if (_existingVideoUrl == null &&
            widget.course?.videoUrl != null) {
          removedVideoUrl = widget.course!.videoUrl;
        }

        _createCourseBloc.add(
          CreateCourseEvent.updateCourse(
            courseId: widget.course!.id,
            data: data,
            coverImageFile: _selectedCoverImage,
            videoFile: _selectedVideo,
            removedCoverImageUrl: removedCoverImageUrl,
            removedVideoUrl: removedVideoUrl,
          ),
        );
      } else {
        _createCourseBloc.add(
          CreateCourseEvent.createCourse(
            data: data,
            coverImageFile: _selectedCoverImage,
            videoFile: _selectedVideo,
          ),
        );
      }

      context.router.maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return BlocConsumer<CreateCourseBloc, CreateCourseState>(
      bloc: _createCourseBloc,
      listener: (context, state) {
        if (state.failureMessage != null) {
          AppSnackBar.showFailureSnackBar(context, state.failureMessage!);
          _createCourseBloc.add(
            const CreateCourseEvent.clearValidationErrors(),
          );
        }
      },
      builder: (context, state) {
        final isSubmitting = state.isSubmitting;

        return Scaffold(
          appBar: CupertinoNavigationBar(
            border: Border.all(color: const Color(0x00000000)),
            backgroundColor: theme.surface,
            previousPageTitle: 'back',
            middle: AppText(
              text: _isEditMode ? 'Edit Course' : 'Create Course',
              fontSize: 17,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.43,
            ),
            trailing: CupertinoButton(
              sizeStyle: CupertinoButtonSize.small,
              padding: EdgeInsets.zero,
              onPressed: isSubmitting ? null : _onSubmitPressed,
              child: AppText(
                color: isSubmitting
                    ? theme.onSurfaceVariant.withValues(alpha: 0.5)
                    : theme.primary,
                text: _isEditMode ? 'Update' : 'Post',
                fontSize: 17,
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Form(
                key: _formKey,
                autovalidateMode: state.showErrorMessage
                    ? AutovalidateMode.always
                    : AutovalidateMode.disabled,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    4.toVert,
                    // Cover Image
                    GestureDetector(
                      onTap: _pickCoverImage,
                      child: Container(
                        height: 150,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          color: theme.primaryFixed.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(16),
                          image: _selectedCoverImage != null
                              ? DecorationImage(
                                  image: FileImage(_selectedCoverImage!),
                                  fit: BoxFit.cover,
                                )
                              : _existingCoverImageUrl != null
                              ? DecorationImage(
                                  image: CachedNetworkImageProvider(
                                    _existingCoverImageUrl!,
                                  ),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child:
                            _selectedCoverImage == null &&
                                _existingCoverImageUrl == null
                            ? Center(
                                child: Icon(
                                  NaijaImpactIcons.camera,
                                  size: 30,
                                  color: theme.onPrimary,
                                ),
                              )
                            : null,
                      ),
                    ),
                    if (state.showErrorMessage && state.coverImageError != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4, left: 12),
                        child: Text(
                          state.coverImageError!,
                          style: TextStyle(
                            color: theme.error,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    16.toVert,
                    Column(
                      spacing: 5,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        _buildTitleField(state, theme),
                        // Category
                        _buildCategoryField(state, theme),
                        // Amount
                        _buildAmountField(state, theme),
                        // Description
                        _buildDescriptionField(state, theme),
                        // Video Upload
                        _buildVideoUploadField(theme),
                        // What you will learn
                        _buildWhatYouWillLearnField(theme),
                      ],
                    ),
                    34.toVert,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTitleField(CreateCourseState state, ColorScheme theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        const AppText(
          textAlign: TextAlign.start,
          text: 'Title',
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        AppTextField(
          controller: _titleController,
          hasFillColor: false,
          maxLength: 30,
          borderSideColor: theme.inverseSurface,
          hint: 'Enter course title',
          onChanged: (value) => _createCourseBloc.add(
            CreateCourseEvent.validateTitle(value),
          ),
          validator: (_) => state.showErrorMessage ? state.titleError : null,
        ),
      ],
    );
  }

  Widget _buildCategoryField(CreateCourseState state, ColorScheme theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        const AppText(
          textAlign: TextAlign.start,
          text: 'Category',
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        OverlayPortal(
          controller: _categoryOverlayController,
          overlayChildBuilder: (context) {
            final renderBox =
                _categoryFieldKey.currentContext?.findRenderObject()
                    as RenderBox?;
            final size = renderBox?.size ?? Size.zero;
            final offset = renderBox?.localToGlobal(Offset.zero) ?? Offset.zero;

            return Positioned(
              left: offset.dx,
              top: offset.dy + size.height + 4,
              width: size.width,
              child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  constraints: const BoxConstraints(maxHeight: 200),
                  decoration: BoxDecoration(
                    color: theme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: theme.outlineVariant,
                      width: 0.5,
                    ),
                  ),
                  child: state.isLoadingCategories
                      ? const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: AppLoadingIndicator()),
                        )
                      : state.categories.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(
                            child: AppText(
                              text: 'No categories available',
                              fontSize: 14,
                            ),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount: state.categories.length,
                          itemBuilder: (context, index) {
                            final category = state.categories[index];
                            return _buildCategoryTile(category, theme);
                          },
                        ),
                ),
              ),
            );
          },
          child: AppTextField(
            key: _categoryFieldKey,
            controller: _categoryController,
            focusNode: _categoryFocusNode,
            hasFillColor: false,
            readOnly: true,
            borderSideColor: theme.inverseSurface,
            hint: 'Choose Category',
            suffixIcon: const Icon(
              CupertinoIcons.chevron_down_circle,
            ),
            validator: (_) {
              if (!state.showErrorMessage) return null;
              if (_selectedCategoryId == null) {
                return state.categoryError ?? 'Please select a category';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryTile(
    LmsCourseCategoryModel category,
    ColorScheme theme,
  ) {
    return InkWell(
      onTap: () => _selectCategory(category),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppText(
                    text: category.name,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  if (category.description != null &&
                      category.description!.isNotEmpty)
                    AppText(
                      text: category.description!,
                      fontSize: 12,
                      color: theme.onSurfaceVariant,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountField(CreateCourseState state, ColorScheme theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        const AppText(
          textAlign: TextAlign.start,
          text: 'Amount ₦',
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        AppTextField(
          controller: _amountController,
          disableSuffixConstraint: true,
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: [
              const AppText(
                text: 'Free',
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              CupertinoSwitch(
                value: _isFree,
                onChanged: (value) {
                  setState(() {
                    _isFree = value;
                    if (value) {
                      _amountController.text = '0.00';
                    }
                  });
                  _createCourseBloc.add(
                    CreateCourseEvent.validateAmount(
                      amount: _amountController.text,
                      isFree: value,
                    ),
                  );
                },
              ),
            ],
          ),
          hasFillColor: false,
          maxLength: 30,
          borderSideColor: theme.inverseSurface,
          hint: 'Enter Amount',
          readOnly: _isFree,
          keyboardType: TextInputType.number,
          onChanged: (value) => _createCourseBloc.add(
            CreateCourseEvent.validateAmount(amount: value, isFree: _isFree),
          ),
          validator: (_) => state.showErrorMessage ? state.amountError : null,
        ),
      ],
    );
  }

  Widget _buildDescriptionField(CreateCourseState state, ColorScheme theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        const AppText(
          textAlign: TextAlign.start,
          text: 'Description',
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        AppTextField(
          controller: _descriptionController,
          hasFillColor: false,
          maxLines: 4,
          minLines: 3,
          maxLength: 3000,
          borderSideColor: theme.inverseSurface,
          hint: 'Enter course description',
          onChanged: (value) => _createCourseBloc.add(
            CreateCourseEvent.validateDescription(value),
          ),
          validator: (_) =>
              state.showErrorMessage ? state.descriptionError : null,
        ),
      ],
    );
  }

  Widget _buildVideoUploadField(ColorScheme theme) {
    final hasVideo = _selectedVideo != null || _existingVideoUrl != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        const AppText(
          textAlign: TextAlign.start,
          text: 'Upload Video (MP4)',
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        GestureDetector(
          onTap: _pickVideo,
          child: Container(
            height: 100,
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: theme.inverseSurface, width: .3),
              borderRadius: BorderRadius.circular(16),
            ),
            child: hasVideo
                ? Stack(
                    children: [
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              AssetIcons.uploadClip,
                              height: 50,
                              width: 50,
                            ),
                            4.toVert,
                            AppText(
                              text: _selectedVideo != null
                                  ? _selectedVideo!.path.split('/').last
                                  : 'Video selected',
                              fontSize: 12,
                              color: theme.onSurfaceVariant,
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: GestureDetector(
                          onTap: _removeVideo,
                          child: SvgPicture.asset(
                            AssetIcons.close,
                            height: 24,
                            width: 24,
                            colorFilter: ColorFilter.mode(
                              theme.error,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : Center(
                    child: SvgPicture.asset(
                      AssetIcons.uploadClip,
                      height: 50,
                      width: 50,
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildWhatYouWillLearnField(ColorScheme theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        const AppText(
          textAlign: TextAlign.start,
          text: 'What they will learn',
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        if (_whatToLearnList.isNotEmpty)
          Column(
            children: List.generate(_whatToLearnList.length, (index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: theme.surfaceContainerHighest.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: AppText(
                          text: _whatToLearnList[index],
                          fontSize: 14,
                          color: theme.onSurfaceVariant,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _removeLearnItem(index),
                        child: SvgPicture.asset(
                          AssetIcons.close,
                          height: 24,
                          width: 24,
                          colorFilter: ColorFilter.mode(
                            theme.error,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        AppTextField(
          controller: _whatYouWillLearnController,
          hasFillColor: true,
          fillColor: theme.surfaceContainerHighest.withOpacity(0.3),
          borderSideColor: Colors.transparent,
          hint: 'Write here',
          onFieldSubmitted: (_) => _addLearnItem(),
        ),
        GestureDetector(
          onTap: _addLearnItem,
          child: const Icon(Icons.add, size: 24, color: Colors.green),
        ),
      ],
    );
  }
}
