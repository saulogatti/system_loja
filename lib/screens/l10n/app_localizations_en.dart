// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Store Management System';

  @override
  String get actionSave => 'Save';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionDelete => 'Delete';

  @override
  String actionDeleteItem(String item) {
    return 'Delete $item';
  }

  @override
  String get actionConfirm => 'Confirm';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionAdd => 'Add';

  @override
  String get actionClose => 'Close';

  @override
  String get actionBack => 'Back';

  @override
  String get actionSearch => 'Search';

  @override
  String get actionRemove => 'Remove';

  @override
  String get actionRetry => 'Try again';

  @override
  String get actionYes => 'Yes';

  @override
  String get actionNo => 'No';

  @override
  String get loading => 'Loading...';

  @override
  String get fieldName => 'Name';

  @override
  String get fieldEmail => 'Email';

  @override
  String get fieldPhone => 'Phone';

  @override
  String get fieldCpf => 'CPF';

  @override
  String get fieldCnpj => 'CNPJ';

  @override
  String get fieldAddress => 'Address';

  @override
  String get fieldStreet => 'Street';

  @override
  String get fieldZipCode => 'ZIP code';

  @override
  String get fieldNeighborhood => 'Neighborhood';

  @override
  String get fieldCity => 'City';

  @override
  String get fieldState => 'State';

  @override
  String get fieldDescription => 'Description';

  @override
  String get fieldPrice => 'Price';

  @override
  String get fieldStock => 'Stock';

  @override
  String get fieldCode => 'Code';

  @override
  String get fieldCategory => 'Category';

  @override
  String get hintStreet => 'E.g.: 123 Flower Street';

  @override
  String get hintNeighborhood => 'E.g.: Downtown';

  @override
  String get hintCity => 'E.g.: São Paulo';

  @override
  String get hintState => 'E.g.: SP';

  @override
  String get hintEmail => 'E.g.: name@example.com';

  @override
  String get hintCpf => 'E.g.: 000.000.000-00';

  @override
  String get hintPhone => 'E.g.: (11) 99999-9999';

  @override
  String validationRequired(String field) {
    return '$field is required';
  }

  @override
  String validationMinLength(String field, int min) {
    return '$field must be at least $min characters';
  }

  @override
  String validationMaxLength(String field, int max) {
    return '$field must be at most $max characters';
  }

  @override
  String get validationInvalidEmail => 'Invalid email';

  @override
  String get validationPriceInvalid => 'Invalid price. Use numbers only (e.g.: 10.50)';

  @override
  String get validationPriceNegative => 'Price cannot be negative';

  @override
  String get validationPriceDecimals => 'Price must have at most 2 decimal places';

  @override
  String get validationCodeChars => 'Code must contain only letters, numbers and hyphens';

  @override
  String get validationQuantityRequired => 'Quantity is required';

  @override
  String get validationQuantityInvalid => 'Invalid quantity. Use whole numbers only';

  @override
  String get validationQuantityNegative => 'Quantity cannot be negative';

  @override
  String get validationStockInvalid => 'Invalid stock. Use whole numbers only';

  @override
  String get validationStockNegative => 'Stock cannot be negative';

  @override
  String get reportExportCsv => 'Export CSV';

  @override
  String get reportSharePdf => 'Share PDF';

  @override
  String get reportPrintPdf => 'Print PDF';

  @override
  String get reportExportTooltip => 'Export report';

  @override
  String get reportNoDataTooltip => 'Add items to enable the report';
}
