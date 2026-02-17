import 'package:naija_impact/l10n/gen/app_localizations.dart';

/// Validator class for funding form fields
class FundingValidator {
  static AppLocalizations? _l10n;

  static void initialize(AppLocalizations l10n) {
    _l10n = l10n;
  }

  static String? validateTitle(String? title) {
    if (title == null || title.trim().isEmpty) {
      return 'Title is required';
    }
    if (title.trim().length < 3) {
      return 'Title must be at least 3 characters';
    }
    if (title.trim().length > 100) {
      return 'Title must not exceed 100 characters';
    }
    return null;
  }

  static String? validateCategory(String? category) {
    if (category == null || category.trim().isEmpty) {
      return 'Category is required';
    }
    if (category.trim().length < 2) {
      return 'Category must be at least 2 characters';
    }
    if (category.trim().length > 50) {
      return 'Category must not exceed 50 characters';
    }
    return null;
  }

  static String? validateGoalAmount(String? goalAmount) {
    if (goalAmount == null || goalAmount.trim().isEmpty) {
      return 'Goal amount is required';
    }
    final amount = double.tryParse(goalAmount.replaceAll(',', ''));
    if (amount == null) {
      return 'Please enter a valid number';
    }
    if (amount <= 0) {
      return 'Goal amount must be greater than 0';
    }
    if (amount > 999999999) {
      return 'Goal amount is too large';
    }
    return null;
  }

  static String? validateImpact(String? impact) {
    if (impact == null || impact.trim().isEmpty) {
      return 'Impact is required';
    }
    if (impact.trim().length < 5) {
      return 'Impact must be at least 5 characters';
    }
    if (impact.trim().length > 200) {
      return 'Impact must not exceed 200 characters';
    }
    return null;
  }

  static String? validateDescription(String? description) {
    if (description == null || description.trim().isEmpty) {
      return 'Description is required';
    }
    if (description.trim().length < 10) {
      return 'Description must be at least 10 characters';
    }
    if (description.trim().length > 3000) {
      return 'Description must not exceed 3000 characters';
    }
    return null;
  }

  static String? validateCoverImage(String? coverImageUrl) {
    if (coverImageUrl == null || coverImageUrl.isEmpty) {
      return 'Cover image is required';
    }
    return null;
  }
}
