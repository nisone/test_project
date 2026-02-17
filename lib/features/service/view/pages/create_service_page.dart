import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/app_textfield.dart';
import 'package:naija_impact/core/ui_component/custom_dropdown.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/core/utils/picker.dart';
import 'package:naija_impact/features/service/model/service_category.dart';
import 'package:naija_impact/features/service/view_model/service_bloc/service_bloc.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';

@RoutePage()
class CreateServicePage extends StatefulWidget {
  const CreateServicePage({super.key});

  @override
  State<CreateServicePage> createState() => _CreateServicePageState();
}

class _CreateServicePageState extends State<CreateServicePage> {
  final _categoryType = <String>['Artisan', 'Professional'];
  String? _selectedServiceType = 'Artisan';
  String? _selectedCategory;
  File? _selectedImage;
  late final ServiceBloc _serviceBloc;

  final _titleController = TextEditingController();
  final _contactController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void initState() {
    _serviceBloc = getIt<ServiceBloc>();
    _serviceBloc.add(const ServiceEvent.getServiceCategories());
    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contactController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    _serviceBloc.close();
    super.dispose();
  }

  void _validateAndSubmit() {
    if (_titleController.text.trim().isEmpty) {
      AppSnackBar.showFailureSnackBar(context, 'Please enter service title');
      return;
    }

    if (_selectedServiceType == null) {
      AppSnackBar.showFailureSnackBar(
        context,
        'Please select service type (Artisan or Professional)',
      );
      return;
    }

    if (_contactController.text.trim().isEmpty) {
      AppSnackBar.showFailureSnackBar(context, 'Please enter contact number');
      return;
    }

    if (_locationController.text.trim().isEmpty) {
      AppSnackBar.showFailureSnackBar(context, 'Please enter location');
      return;
    }

    if (_descriptionController.text.trim().isEmpty) {
      AppSnackBar.showFailureSnackBar(
        context,
        'Please enter service description',
      );
      return;
    }
    if (_selectedImage == null) {
      AppSnackBar.showFailureSnackBar(
        context,
        'Please select an image',
      );
      return;
    }

    final data = {
      'title': _titleController.text.trim(),
      'category_id': _selectedCategory,
      'phone_number': _contactController.text.trim(),
      'address': _locationController.text.trim(),
      'description': _descriptionController.text.trim(),
      'image_file': _selectedImage,
      'user_id': authProfileNotifier.value!.id,
    };

    _serviceBloc.add(
      ServiceEvent.createService(
        data: data,
        onSuccess: () {
          // AppSnackBar.showSuccessSnackBar(
          //   context,
          //   'Service created successfully',
          // );
          // context.router.maybePop();
        },
        onFailure: (message) {
          // AppSnackBar.showFailureSnackBar(context, message);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return BlocListener<ServiceBloc, ServiceState>(
      bloc: _serviceBloc,
      listener: (context, state) {
        if (state.status == CommonStateStatus.loading) {
          // Show loading indicator if needed
        }
      },
      child: Scaffold(
        appBar: CupertinoNavigationBar(
          backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
          previousPageTitle: 'back',
          middle: const AppText(
            text: 'Create Service',
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.43,
          ),
          trailing: CupertinoButton(
            sizeStyle: CupertinoButtonSize.small,
            padding: EdgeInsets.zero,
            onPressed: _validateAndSubmit,
            child: AppText(
              color: theme.primary,
              text: 'Post',
              fontSize: 17,
            ),
          ),
          //  BlocBuilder<ServiceBloc, ServiceState>(
          //   bloc: _serviceBloc,
          //   builder: (context, state) {
          //     final isLoading = state.status == CommonStateStatus.loading;
          //     return InkWell(
          //       onTap: isLoading ? null : _validateAndSubmit,
          //       child: isLoading
          //           ? const CupertinoActivityIndicator()
          //           : AppText(
          //               color: theme.primaryContainer,
          //               text: 'Post',
          //               fontSize: 17,
          //             ),
          //     );
          //   },
          // ),
        ),
        body: BlocConsumer<ServiceBloc, ServiceState>(
          bloc: _serviceBloc,
          listenWhen: (previous, current) => previous != current,
          listener: (context, state) async {
            if (state.status == CommonStateStatus.loading) {
              await EasyLoading.show(
                status: 'Creating service',
                maskType: EasyLoadingMaskType.custom,
              );
            }
            if (state.status == CommonStateStatus.failure) {
              await EasyLoading.dismiss();
              AppSnackBar.showFailureSnackBar(
                context,
                state.failureMessage ?? '',
              );
            }
            if (state.status == CommonStateStatus.success) {
              await EasyLoading.dismiss();
              Navigator.of(context).pop();
            } else {}
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    4.toVert,
                    GestureDetector(
                      onTap: () async {
                        final result = await pickFiles(
                          FileType.image,
                          allowMultiple: false,
                          compressionQuality: 85,
                        );
                        setState(() {
                          _selectedImage = File(result!.files.first.path!);
                        });
                      },
                      child: Container(
                        height: 150,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          color: theme.primaryFixed.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(16),
                          image: _selectedImage == null
                              ? null
                              : DecorationImage(
                                  image: FileImage(_selectedImage!),
                                  fit: BoxFit.cover,
                                ),
                        ),
                        child: Center(
                          child: Icon(
                            NaijaImpactIcons.camera,
                            size: 30,
                            color: theme.onPrimary,
                          ),
                        ),
                      ),
                    ),
                    16.toVert,
                    Column(
                      spacing: 5,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _fieldsHelperFunction(
                          controller: _titleController,
                          maxLength: 30,
                          headText: 'Title',
                          hint: 'Enter Service title',
                          theme: theme,
                        ),
                        Row(
                          children: List.generate(_categoryType.length, (
                            index,
                          ) {
                            return Flexible(
                              child: Row(
                                spacing: 10,
                                children: [
                                  AppText(
                                    text: _categoryType[index],
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  Transform.scale(
                                    scale: 1.3,
                                    child: RadioGroup(
                                      groupValue: _selectedServiceType,
                                      onChanged: (value) {
                                        setState(() {
                                          _selectedServiceType = value;
                                        });
                                      },
                                      child: Radio<String>.adaptive(
                                        value: _categoryType[index],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
                        10.toSizedBoxVertical,
                        BlocBuilder<ServiceBloc, ServiceState>(
                          bloc: _serviceBloc,
                          builder: (context, state) {
                            final categories = state.categories
                                .where((cat) {
                                  if (_selectedServiceType == null) return true;
                                  final serviceType =
                                      _selectedServiceType == 'Artisan'
                                      ? ServiceType.artisan
                                      : ServiceType.professional;
                                  return cat.serviceType == serviceType;
                                })
                                .map((cat) => cat.name)
                                .toList();

                            return AppDropDownWidget(
                              items: categories,
                              filled: false,
                              hint: 'Select Category',
                              onChanged: (value) {
                                setState(() {
                                  final selectedCat = state.categories
                                      .firstWhere(
                                        (cat) => cat.name == value,
                                      );
                                  _selectedCategory = selectedCat.id;
                                });
                              },
                            );
                          },
                        ),
                        10.toSizedBoxVertical,
                        _fieldsHelperFunction(
                          controller: _contactController,
                          headText: 'Contact',
                          // hint: 'Enter Phone number',
                          maxLength: 10,
                          theme: theme,
                          isPhoneField: true,
                          prefixText: '+234',
                          formatter: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                        ),
                        _fieldsHelperFunction(
                          controller: _locationController,
                          headText: 'Location',
                          hint: 'Enter Location e.g Lagos, Nigeria',
                          theme: theme,
                        ),
                        _fieldsHelperFunction(
                          controller: _descriptionController,
                          expands: true,
                          headText: 'Description',
                          hint: 'Enter Service description',
                          theme: theme,
                          maxLength: 3000,
                          maxLines: 3,
                        ),
                      ],
                    ),
                    34.toVert,
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Column _fieldsHelperFunction({
    required String headText,
    String? hint,
    required ColorScheme theme,
    TextEditingController? controller,
    bool hasSwitch = false,
    int? maxLength,
    bool expands = false,
    int? minLines,
    int? maxLines,
    List<TextInputFormatter>? formatter,
    bool? isPhoneField,
    String? prefixText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Row(
          spacing: 4,
          children: [
            Expanded(
              child: AppText(
                textAlign: TextAlign.start,
                text: headText,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (hasSwitch)
              Row(
                spacing: 4,
                children: [
                  const AppText(
                    text: 'Doctor',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  CupertinoSwitch(value: false, onChanged: (_) {}),
                ],
              ),
          ],
        ),

        AppTextField(
          controller: controller,
          hasFillColor: false,
          maxLength: maxLength,
          minLines: minLines,
          maxLines: maxLines,
          borderSideColor: theme.inverseSurface,
          hint: hint,
          inputFormatters: formatter,
          isPhoneField: isPhoneField ?? false,
          prefixText: prefixText,
        ),
      ],
    );
  }
}
