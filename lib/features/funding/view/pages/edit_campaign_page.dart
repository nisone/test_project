import 'dart:collection';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/services/media_service.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/app_textfield.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/core/utils/picker.dart';
import 'package:naija_impact/features/funding/model/funding_category_model.dart';
import 'package:naija_impact/features/funding/model/funding_model.dart';
import 'package:naija_impact/features/funding/model_view/funding_bloc.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';

@RoutePage()
class EditCampaignPage extends StatefulWidget {
  const EditCampaignPage({
    super.key,
    this.funding,
    this.fundingId,
  }) : assert(
         funding != null || fundingId != null,
         'Either funding or fundingId must be provided',
       );

  final FundingModel? funding;
  final String? fundingId;

  @override
  State<EditCampaignPage> createState() => _EditCampaignPageState();
}

class _EditCampaignPageState extends State<EditCampaignPage> {
  late final FundingBloc _fundingBloc;
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _titleController = TextEditingController();
  final _categoryController = TextEditingController();
  final _goalAmountController = TextEditingController();
  final _impactController = TextEditingController();
  final _descriptionController = TextEditingController();

  // Focus nodes
  final _categoryFocusNode = FocusNode();

  // Overlay
  final _categoryOverlayController = OverlayPortalController();
  final _categoryFieldKey = GlobalKey();

  // Selected values
  String? _selectedCategoryId;
  String? _selectedCategoryName;

  // Image
  File? _selectedImage;
  String? _uploadedImageUrl;
  bool _isUploadingImage = false;
  bool _isLoading = false;

  String? _fundingId;

  @override
  void initState() {
    super.initState();
    _fundingBloc = getIt<FundingBloc>();
    _fundingBloc.add(const FundingEvent.clearValidationErrors());
    _fundingBloc.add(const FundingEvent.getCategories());

    _categoryFocusNode.addListener(_onCategoryFocusChanged);

    // Initialize with provided data
    if (widget.funding != null) {
      _initializeWithFunding(widget.funding!);
    } else if (widget.fundingId != null) {
      _fundingId = widget.fundingId;
      _loadFundingData();
    }
  }

  void _initializeWithFunding(FundingModel funding) {
    _fundingId = funding.id;
    _titleController.text = funding.title;
    _selectedCategoryId = funding.categoryId;
    _selectedCategoryName = funding.categoryName;
    _categoryController.text = funding.categoryName ?? '';
    _goalAmountController.text = funding.goalAmount.toString();
    _impactController.text = funding.impact ?? '';
    _descriptionController.text = funding.description ?? '';
    _uploadedImageUrl = funding.coverImageUrl;
  }

  void _loadFundingData() {
    setState(() {
      _isLoading = true;
    });

    _fundingBloc.add(
      FundingEvent.getFunding(
        widget.fundingId!,
        onSuccess: (funding) {
          if (funding != null) {
            setState(() {
              _initializeWithFunding(funding);
              _isLoading = false;
            });
          }
        },
      ),
    );
  }

  @override
  void dispose() {
    _categoryFocusNode.removeListener(_onCategoryFocusChanged);
    _titleController.dispose();
    _categoryController.dispose();
    _goalAmountController.dispose();
    _impactController.dispose();
    _descriptionController.dispose();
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

  void _selectCategory(FundingCategoryModel category) {
    setState(() {
      _selectedCategoryId = category.id;
      _selectedCategoryName = category.name;
      _categoryController.text = category.name;
    });
    _categoryOverlayController.hide();
    _categoryFocusNode.unfocus();
    _fundingBloc.add(FundingEvent.validateCategory(category.name));
  }

  Future<void> _pickImage() async {
    final result = await pickFiles(
      FileType.image,
      allowMultiple: false,
      compressionQuality: 85,
    );

    if (result != null && result.files.isNotEmpty) {
      final file = result.files.first;
      if (file.path != null) {
        setState(() {
          _selectedImage = File(file.path!);
        });
        await _uploadImage();
      }
    }
  }

  Future<void> _uploadImage() async {
    if (_selectedImage == null) return;

    setState(() {
      _isUploadingImage = true;
    });

    try {
      final mediaService = getIt<MediaService>();
      final imageUrl = await mediaService.uploadFile(
        _selectedImage!,
        folder: 'funding_campaigns',
        quality: 85,
      );

      setState(() {
        _uploadedImageUrl = imageUrl;
        _isUploadingImage = false;
      });

      _fundingBloc.add(FundingEvent.validateCoverImage(imageUrl));
    } catch (e) {
      setState(() {
        _isUploadingImage = false;
      });
      if (mounted) {
        AppSnackBar.showFailureSnackBar(
          context,
          'Failed to upload image. Please try again.',
        );
      }
    }
  }

  void _onUpdatePressed() {
    if (_fundingId == null) return;

    // Enable showing validation errors
    _fundingBloc.add(const FundingEvent.setShowErrorMessage());

    // Trigger validation for all fields
    _fundingBloc.add(FundingEvent.validateTitle(_titleController.text));
    _fundingBloc.add(FundingEvent.validateCategory(_categoryController.text));
    _fundingBloc.add(
      FundingEvent.validateGoalAmount(_goalAmountController.text),
    );
    _fundingBloc.add(FundingEvent.validateImpact(_impactController.text));
    _fundingBloc.add(
      FundingEvent.validateDescription(_descriptionController.text),
    );
    _fundingBloc.add(FundingEvent.validateCoverImage(_uploadedImageUrl));

    // Check category selection and cover image (not part of Form)
    final isCategoryValid = _selectedCategoryId != null;
    final isCoverImageValid = _uploadedImageUrl != null;

    // Use form validation for text fields
    final isFormValid = _formKey.currentState?.validate() ?? false;

    if (isFormValid && isCategoryValid && isCoverImageValid) {
      final data = HashMap<String, dynamic>.from({
        'title': _titleController.text.trim(),
        'category_id': _selectedCategoryId,
        'goal_amount': double.parse(
          _goalAmountController.text.replaceAll(',', ''),
        ),
        'impact': _impactController.text.trim(),
        'description': _descriptionController.text.trim(),
        'cover_image_url': _uploadedImageUrl,
        'funding_type': 'campaign',
      });

      _fundingBloc.add(
        FundingEvent.updateFunding(
          _fundingId!,
          data,
          onSuccess: (funding) {
            if (!mounted) return;
            AppSnackBar.showSuccessSnackBar(
              context,
              'Campaign updated successfully',
              onClose: () {
                context.maybePop<FundingModel>(funding);
              },
            );
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accentColor = colorScheme.primary;

    return BlocConsumer<FundingBloc, FundingState>(
      bloc: _fundingBloc,
      listener: (context, state) {
        if (state.isUpdating) {
          EasyLoading.show();
        } else {
          EasyLoading.dismiss();
        }
        if (state.failureMessage != null) {
          EasyLoading.dismiss();
          AppSnackBar.showFailureSnackBar(context, state.failureMessage!);
          _fundingBloc.add(const FundingEvent.clearValidationErrors());
        }
      },
      builder: (context, state) {
        final isUpdating = state.isUpdating;

        return Scaffold(
          appBar: CupertinoNavigationBar(
            backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
            previousPageTitle: 'back',
            middle: Text(
              'Edit Campaign',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 17,
                color: colorScheme.onSurface,
              ),
            ),
            trailing: CupertinoButton(
              sizeStyle: CupertinoButtonSize.small,
              padding: EdgeInsets.zero,
              onPressed: (isUpdating || _isLoading) ? null : _onUpdatePressed,
              child: Text(
                'Update',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: (isUpdating || _isLoading)
                      ? colorScheme.onSurfaceVariant.withValues(
                          alpha: 0.5,
                        )
                      : accentColor,
                  fontWeight: FontWeight.w400,
                  fontSize: 17,
                  letterSpacing: -.43,
                ),
              ),
            ),
          ),
          body: _isLoading
              ? const Center(child: AppLoadingIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: state.showErrorMessage
                        ? AutovalidateMode.always
                        : AutovalidateMode.disabled,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Cover Image
                        GestureDetector(
                          onTap: _isUploadingImage ? null : _pickImage,
                          child: Container(
                            height: 150,
                            width: double.maxFinite,
                            decoration: BoxDecoration(
                              color: colorScheme.primaryContainer.withValues(
                                alpha: .3,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              image: _uploadedImageUrl != null
                                  ? DecorationImage(
                                      image: NetworkImage(_uploadedImageUrl!),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                            ),
                            child: _isUploadingImage
                                ? const Center(child: AppLoadingIndicator())
                                : _uploadedImageUrl == null
                                ? const Icon(
                                    NaijaImpactIcons.camera,
                                    color: Colors.white,
                                    size: 30,
                                  )
                                : null,
                          ),
                        ),
                        if (state.showErrorMessage &&
                            state.coverImageError != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 4, left: 12),
                            child: Text(
                              state.coverImageError!,
                              style: TextStyle(
                                color: colorScheme.error,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        16.toVert,

                        // Title
                        const AppText(
                          text: 'Title',
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                        8.toVert,
                        AppTextField(
                          controller: _titleController,
                          maxLength: 30,
                          maxLines: 1,
                          fillColor: Colors.transparent,
                          borderSideColor: colorScheme.outline,
                          hint: 'Enter Campaign title',
                          onChanged: (value) => _fundingBloc.add(
                            FundingEvent.validateTitle(value),
                          ),
                          validator: (_) =>
                              state.showErrorMessage ? state.titleError : null,
                        ),
                        16.toVert,

                        // Category
                        const AppText(
                          text: 'Category',
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                        8.toVert,
                        OverlayPortal(
                          controller: _categoryOverlayController,
                          overlayChildBuilder: (context) {
                            final renderBox =
                                _categoryFieldKey.currentContext
                                        ?.findRenderObject()
                                    as RenderBox?;
                            final size = renderBox?.size ?? Size.zero;
                            final offset =
                                renderBox?.localToGlobal(Offset.zero) ??
                                Offset.zero;

                            return Positioned(
                              left: offset.dx,
                              top: offset.dy + size.height + 4,
                              width: size.width,
                              child: Material(
                                elevation: 4,
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  constraints: const BoxConstraints(
                                    maxHeight: 200,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colorScheme.surface,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: colorScheme.outlineVariant,
                                      width: 0.5,
                                    ),
                                  ),
                                  child:
                                      state.categoriesStatus ==
                                          CommonStateStatus.loading
                                      ? const Padding(
                                          padding: EdgeInsets.all(16),
                                          child: Center(
                                            child: AppLoadingIndicator(),
                                          ),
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
                                            final category =
                                                state.categories[index];
                                            return _buildCategoryTile(
                                              category,
                                              colorScheme,
                                            );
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
                            maxLines: 1,
                            fillColor: Colors.transparent,
                            readOnly: true,
                            borderSideColor: colorScheme.outline,
                            hint: 'Choose Category',
                            suffixIcon: const Icon(
                              CupertinoIcons.chevron_down_circle,
                            ),
                            validator: (_) {
                              if (!state.showErrorMessage) return null;
                              if (_selectedCategoryId == null) {
                                return state.categoryError ??
                                    'Please select a category';
                              }
                              return null;
                            },
                          ),
                        ),
                        16.toVert,

                        // Goal Amount
                        const AppText(
                          text: 'Goal Amount ₦',
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                        8.toVert,
                        AppTextField(
                          controller: _goalAmountController,
                          maxLength: 30,
                          maxLines: 1,
                          fillColor: Colors.transparent,
                          borderSideColor: colorScheme.outline,
                          hint: 'Enter Goal Amount',
                          keyboardType: TextInputType.number,
                          onChanged: (value) => _fundingBloc.add(
                            FundingEvent.validateGoalAmount(value),
                          ),
                          validator: (_) => state.showErrorMessage
                              ? state.goalAmountError
                              : null,
                        ),
                        16.toVert,

                        // Impact
                        const AppText(
                          text: 'Impact',
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                        8.toVert,
                        AppTextField(
                          controller: _impactController,
                          maxLength: 40,
                          maxLines: 1,
                          fillColor: Colors.transparent,
                          borderSideColor: colorScheme.outline,
                          hint: 'Enter Impact',
                          onChanged: (value) => _fundingBloc.add(
                            FundingEvent.validateImpact(value),
                          ),
                          validator: (_) =>
                              state.showErrorMessage ? state.impactError : null,
                        ),
                        16.toVert,

                        // Description
                        const AppText(
                          text: 'Description',
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                        8.toVert,
                        AppTextField(
                          controller: _descriptionController,
                          maxLength: 3000,
                          maxLines: 3,
                          fillColor: Colors.transparent,
                          borderSideColor: colorScheme.outline,
                          hint: 'Enter Description',
                          onChanged: (value) => _fundingBloc.add(
                            FundingEvent.validateDescription(value),
                          ),
                          validator: (_) => state.showErrorMessage
                              ? state.descriptionError
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  Widget _buildCategoryTile(
    FundingCategoryModel category,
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
}
