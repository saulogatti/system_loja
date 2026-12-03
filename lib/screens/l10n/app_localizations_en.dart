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

  @override
  String actionEditItem(String item) {
    return 'Edit $item';
  }

  @override
  String get issuerTitle => 'Issuing Company';

  @override
  String get issuerSavedSuccess => 'Issuing company data saved successfully.';

  @override
  String issuerSaveError(String message) {
    return 'Error saving issuing company data: $message';
  }

  @override
  String get issuerAccessTitle => 'System Access';

  @override
  String get issuerAccessReserved => 'Reserved for future access key validation';

  @override
  String get issuerAccessKeyLabel => 'Access Key';

  @override
  String get issuerAccessKeyHint => 'Coming soon';

  @override
  String get issuerAccessKeyVisibilityTooltip => 'Access key visibility unavailable';

  @override
  String get issuerAccessKeyHelper => 'This field will be enabled in a future version.';

  @override
  String get issuerCompanyData => 'Company Data';

  @override
  String get issuerFantasyNameLabel => 'Trade Name *';

  @override
  String get issuerFantasyNameHint => 'E.g.: My Store';

  @override
  String get issuerFantasyNameRequired => 'Enter the trade name';

  @override
  String get issuerFantasyNameMinLength => 'Trade name must have at least 2 characters';

  @override
  String get issuerEmailHint => 'E.g.: contact@mystore.com';

  @override
  String get issuerEmailRequired => 'Enter the email';

  @override
  String get issuerPhoneRequired => 'Enter the phone number';

  @override
  String get issuerCnpjHint => 'E.g.: 12.345.678/0001-90';

  @override
  String get issuerCnpjRequired => 'Enter the CNPJ';

  @override
  String get issuerDescriptionHint =>
      'Briefly describe the company or the products/services offered';

  @override
  String get issuerLogoTitle => 'Logo';

  @override
  String get issuerLogoSelect => 'Select Image';

  @override
  String get issuerLogoFormats => 'Supported formats: PNG, JPG. Maximum size: 2 MB.';

  @override
  String get issuerLogoSoon => 'Logo selection coming soon.';

  @override
  String get issuerSaveSettings => 'Save Settings';

  @override
  String get logsAnalyticsTitle => 'Log Analysis';

  @override
  String logsEntryAction(String action) {
    return 'Action: $action';
  }

  @override
  String logsEntrySubtitle(
    String user,
    String entity,
    String details,
    String timestamp,
    String createdAt,
  ) {
    return 'User: $user - Entity: $entity\nDetails: $details - Timestamp: $timestamp createdAt: $createdAt';
  }

  @override
  String logsEntrySemantics(
    String action,
    String user,
    String entity,
    String details,
    String timestamp,
    String createdAt,
  ) {
    return 'Action: $action, User: $user, Entity: $entity, Details: $details, Timestamp: $timestamp, Created at: $createdAt';
  }

  @override
  String logsLoadError(String message) {
    return 'Error loading logs: $message\nTap to try again';
  }

  @override
  String get logsSystemTitle => 'System Logs';

  @override
  String get logsSystemClearAll => 'Clear all logs';

  @override
  String get logsSystemClearTitle => 'Clear Logs';

  @override
  String get logsSystemClearConfirm =>
      'Are you sure you want to clear all system logs? This action cannot be undone.';

  @override
  String get logsSystemClearAction => 'Clear';

  @override
  String get logsSystemClearedSuccess => 'System logs cleared successfully.';

  @override
  String get logsSystemClearedTitle => 'Logs cleared successfully';

  @override
  String get logsSystemClearedMessage => 'All system logs have been removed.';

  @override
  String get logsSystemClearedSemantics => 'Logs cleared. No logs recorded.';

  @override
  String get logsSystemLoadPrompt => 'Please load the logs.';

  @override
  String get logsSystemEmptyTitle => 'No logs recorded';

  @override
  String get logsSystemEmptyMessage => 'The system has no recorded errors at the moment.';

  @override
  String get logsSystemEmptySemantics => 'Log list is empty. No logs recorded.';

  @override
  String get logsSystemErrorDetailsTitle => 'Error Details';

  @override
  String logsSystemErrorDetails(String code, String message, String details) {
    return 'Code: $code\nMessage: $message\nDetails: $details';
  }

  @override
  String logsSystemErrorSemantics(String code, String message) {
    return 'Error code $code. Message: $message';
  }

  @override
  String get logsSystemViewDetailsHint => 'View error details';

  @override
  String logsSystemErrorCode(String code) {
    return 'Error Code: $code';
  }

  @override
  String get settingsRestoreData => 'Restore Data';

  @override
  String get settingsSystemSettings => 'System Settings';

  @override
  String get settingsUsers => 'Users';

  @override
  String get settingsRestoreTitle => 'Restore Settings';

  @override
  String get settingsRestoreConfirm =>
      'Do you want to restore all settings to their default values?';

  @override
  String get settingsRestoreAction => 'Restore';

  @override
  String get settingsChooseColor => 'Choose Color';

  @override
  String get settingsRestoreDefaults => 'Restore Default Settings';

  @override
  String get settingsRestoreFromBackup => 'Restore from Backup';

  @override
  String get settingsBackupFrequency => 'Backup Frequency';

  @override
  String get settingsBackupFrequencyDaily => 'Daily';

  @override
  String get settingsBackupFrequencyWeekly => 'Weekly';

  @override
  String get settingsBackupFrequencyMonthly => 'Monthly';

  @override
  String get settingsBackupTitle => 'Data Backup';

  @override
  String get settingsAutoBackup => 'Automatic backup';

  @override
  String get settingsAutoBackupHint => 'Run backups periodically';

  @override
  String get settingsBackupNow => 'Back up now';

  @override
  String get settingsBackupNowHint => 'Create a copy of the data manually';

  @override
  String get settingsNotificationsTitle => 'Notifications';

  @override
  String get settingsNotificationsEnable => 'Enable notifications';

  @override
  String get settingsNotificationsEnableHint => 'Receive system alerts';

  @override
  String get settingsNotifySales => 'Notify sales';

  @override
  String get settingsNotifySalesHint => 'Alerts about new sales';

  @override
  String get settingsNotifyLowStock => 'Notify low stock';

  @override
  String get settingsNotifyLowStockHint => 'Alerts when stock is low';

  @override
  String get settingsLowStockThreshold => 'Low stock threshold';

  @override
  String settingsUnitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count units',
      one: '1 unit',
    );
    return '$_temp0';
  }

  @override
  String get settingsSecurityTitle => 'Security';

  @override
  String get settingsRequirePassword => 'Require password';

  @override
  String get settingsRequirePasswordHint => 'Ask for a password when opening the app';

  @override
  String get settingsLockTimeout => 'Lock timeout';

  @override
  String settingsMinutesShort(int count) {
    return '$count min';
  }

  @override
  String get settingsAllowMultiUser => 'Allow multiple users';

  @override
  String get settingsAllowMultiUserHint => 'Enable user management';

  @override
  String get settingsAppearanceTitle => 'Appearance';

  @override
  String get settingsDarkTheme => 'Dark theme';

  @override
  String get settingsDarkThemeHint => 'Enable dark mode';

  @override
  String get settingsPrimaryColor => 'Primary color';

  @override
  String get settingsPrimaryColorHint => 'Main color of the app';

  @override
  String get settingsDataCleanupTitle => 'Data Cleanup';

  @override
  String get settingsAutoCleanLogs => 'Automatic log cleanup';

  @override
  String get settingsAutoCleanLogsHint => 'Remove old logs automatically';

  @override
  String get settingsLogRetentionDays => 'Days to keep logs';

  @override
  String settingsDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get settingsAnalyzeLogs => 'Analyze system logs';

  @override
  String get settingsAnalyzeLogsHint => 'Open detailed log analysis';

  @override
  String get settingsCleanOldLogsNow => 'Clean old logs now';

  @override
  String get settingsCleanOldLogsNowHint => 'Remove logs based on the setting';

  @override
  String get settingsClearAllData => 'Clear all data';

  @override
  String get settingsClearAllDataHint => 'Remove ALL system data';

  @override
  String get usersTitle => 'User Management';

  @override
  String usersLoadError(String message) {
    return 'Error loading users: $message';
  }

  @override
  String usersDeleted(String name) {
    return 'User \"$name\" deleted successfully!';
  }

  @override
  String usersAdded(String name) {
    return 'User \"$name\" added successfully!';
  }

  @override
  String usersUpdated(String name) {
    return 'User \"$name\" updated successfully!';
  }

  @override
  String get usersDeleteConfirmTitle => 'Confirm Deletion';

  @override
  String usersDeleteConfirmMessage(String name) {
    return 'Do you really want to delete user \"$name\"?';
  }

  @override
  String get usersNotAvailable => 'N/A';

  @override
  String get usersPermissionLevel => 'Permission Level';

  @override
  String get usersRegistrationDate => 'Registration Date';

  @override
  String get usersLastUpdate => 'Last Update';

  @override
  String get usersNewUser => 'New User';

  @override
  String get usersEditUser => 'Edit User';

  @override
  String get usersNameLabel => 'Name *';

  @override
  String get usersNameHint => 'E.g.: John Smith';

  @override
  String get usersEmailLabel => 'Email *';

  @override
  String get usersPasswordLabel => 'Password *';

  @override
  String get usersNewPasswordLabel => 'New Password (leave empty to keep)';

  @override
  String get usersPasswordHint => 'E.g.: Str0ng@Pass';

  @override
  String get usersHidePassword => 'Hide password';

  @override
  String get usersShowPassword => 'Show password';

  @override
  String get usersPasswordHelper => 'At least 8 characters, with uppercase, lowercase and a number';

  @override
  String get usersPasswordRequired => 'Password is required';

  @override
  String get usersPermissionLevelLabel => 'Permission Level *';

  @override
  String get usersPermissionLevelHint => 'E.g.: Regular User';

  @override
  String get usersLevelCommon => 'Regular User';

  @override
  String get usersLevelAdmin => 'Administrator';

  @override
  String get usersAddUser => 'Add User';

  @override
  String get usersSaveChanges => 'Save Changes';

  @override
  String get usersRegisteredTitle => 'Registered Users';

  @override
  String get usersEmptyTitle => 'No users registered';

  @override
  String get usersEmptyMessage => 'User list is empty.';

  @override
  String get usersEmptySemantics => 'User list is empty. No users registered.';

  @override
  String get systemConfigTitle => 'Default Data Settings';

  @override
  String get systemConfigLoadingData => 'Loading data...';

  @override
  String get systemConfigUnitAlreadyAdded => 'Unit of measure already added.';

  @override
  String get systemConfigRestoreDefault => 'Restore defaults';

  @override
  String get systemConfigExport => 'Export';

  @override
  String get systemConfigImport => 'Import';

  @override
  String get systemConfigProductCategories => 'Product categories';

  @override
  String get systemConfigProductCategoriesHint =>
      'Category management is centralized and can be done on a dedicated screen.';

  @override
  String get systemConfigMeasurementUnits => 'Default units of measure';

  @override
  String get systemConfigNewUnit => 'New unit';

  @override
  String get systemConfigNewUnitHint => 'E.g.: UN, KG, BX';

  @override
  String get systemConfigAddUnit => 'Add unit';

  @override
  String get systemConfigNoUnits => 'No units added.';

  @override
  String get systemConfigNoUnitsMessage => 'Unit list is empty.';

  @override
  String get systemConfigNoUnitsSemantics => 'Unit list is empty. No units added.';

  @override
  String get systemConfigPaymentTypes => 'Default payment types';

  @override
  String get systemConfigReportParams => 'Technical report parameters';

  @override
  String get systemConfigEnableSalesByPeriod => 'Enable sales by period';

  @override
  String get systemConfigEnableTopProducts => 'Enable top-selling products';

  @override
  String get systemConfigDefaultPeriod => 'Default period (days)';

  @override
  String get systemConfigDefaultPeriodHint => 'E.g.: 30';

  @override
  String get systemConfigMaintenanceSecurity => 'Maintenance and security settings';

  @override
  String get systemConfigImportTitle => 'Import settings';

  @override
  String get systemConfigImportConfirm =>
      'This action overwrites the current configuration. Do you want to continue?';

  @override
  String get systemConfigCleanOldLogsTitle => 'Clean Old Logs';

  @override
  String systemConfigCleanOldLogsConfirm(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Do you want to remove logs older than $days days?',
      one: 'Do you want to remove logs older than 1 day?',
    );
    return '$_temp0';
  }

  @override
  String get systemConfigWarningTitle => 'WARNING!';

  @override
  String get systemConfigClearAllConfirm =>
      'This action will REMOVE ALL DATA from the system (customers, products, invoices, users and logs).\n\nThis action CANNOT be undone!\n\nAre you sure you want to continue?';

  @override
  String get systemConfigClearAllAction => 'Yes, Clear Everything';

  @override
  String get systemConfigRestoreConfirm =>
      'Do you want to restore the settings to their default values?';

  @override
  String get systemConfigInvalidPeriod => 'Enter a valid default period (greater than zero).';

  @override
  String get systemConfigLogAnalysisTitle => 'System Log Analysis';

  @override
  String get systemConfigAnalyzeErrorLogs => 'Analyze system error logs';

  @override
  String fieldRequiredMarker(String field) {
    return '$field *';
  }

  @override
  String semanticsLabelValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get confirmDeleteTitle => 'Confirm Deletion';

  @override
  String get actionCreate => 'Create';

  @override
  String get hintPrice => 'E.g.: 10.50';

  @override
  String get hintStock => 'E.g.: 10';

  @override
  String get hintProductCode => 'E.g.: PROD-001';

  @override
  String get productsFieldProductName => 'Product Name';

  @override
  String get productsFieldPriceBrl => 'Price (R\$)';

  @override
  String get productsFieldId => 'ID';

  @override
  String get productsFieldRegistrationDate => 'Registration Date';

  @override
  String get productsFieldUpdateDate => 'Last Updated';

  @override
  String get productsHintName => 'E.g.: Smartphone';

  @override
  String get productsHintDescription => 'E.g.: Smartphone with 128GB of storage';

  @override
  String get productsPriceInvalid => 'Invalid price';

  @override
  String get productsStockInvalid => 'Invalid stock';

  @override
  String get productsSelectCategory => 'Select a category';

  @override
  String get productsAddCategoryTooltip => 'Add new category';

  @override
  String get productsDetailsTitle => 'Product Details';

  @override
  String get productsInfoTitle => 'Product Information';

  @override
  String get productsSystemInfoTitle => 'System Information';

  @override
  String get productsSaveChanges => 'Save Changes';

  @override
  String get productsDeleteConfirm => 'Are you sure you want to delete this product?';

  @override
  String get productsUpdatedSuccess => 'Product updated successfully!';

  @override
  String get productsDeletedSuccess => 'Product deleted successfully!';

  @override
  String get productsRegisteredSuccess => 'Product registered successfully!';

  @override
  String get productsRegisterTitle => 'Product Registration';

  @override
  String get productsNew => 'New Product';

  @override
  String get productsAddButton => 'Add Product';

  @override
  String get productsAdding => 'Adding...';

  @override
  String get productsCodeAutoOff => 'Turn off automatic generation';

  @override
  String get productsCodeAutoOn => 'Generate code automatically';

  @override
  String get productsListTitle => 'Registered Products';

  @override
  String get productsEmptyTitle => 'No products registered';

  @override
  String get productsEmptyMessage => 'The product list is empty.';

  @override
  String get productsEmptySemantics => 'The product list is empty. No products registered.';

  @override
  String productsItemSubtitle(String code, String price, int stock) {
    return 'Code: $code\n$price - Stock: $stock';
  }

  @override
  String get categoriesManageTitle => 'Manage Categories';

  @override
  String get categoriesNew => 'New Category';

  @override
  String get categoriesEdit => 'Edit Category';

  @override
  String get categoriesHintName => 'E.g.: Electronics';

  @override
  String get categoriesHintDescription => 'E.g.: General electronic products';

  @override
  String get categoriesCreatedSuccess => 'Category created successfully';

  @override
  String get categoriesUpdatedSuccess => 'Category updated successfully';

  @override
  String get categoriesDeletedSuccess => 'Category removed successfully';

  @override
  String get categoriesEmptyTitle => 'No categories registered';

  @override
  String get categoriesEmptyMessage =>
      'The category list is empty. No categories registered. Tap the + button to add one.';

  @override
  String get categoriesLoadError => 'Error loading categories';

  @override
  String categoriesLoadErrorWithMessage(String message) {
    return 'Error loading categories: $message';
  }

  @override
  String categoriesDeleteConfirm(String name) {
    return 'Are you sure you want to delete the category \"$name\"?\n\nThis action cannot be undone and will fail if there are associated products.';
  }

  @override
  String get actionSaveChanges => 'Save changes';

  @override
  String get actionOk => 'OK';

  @override
  String actionRemoveItem(String item) {
    return 'Remove $item';
  }

  @override
  String get fieldFullName => 'Full name';

  @override
  String get fieldCompanyName => 'Company name';

  @override
  String get fieldRegistrationDate => 'Registration date';

  @override
  String get fieldLastUpdate => 'Last update';

  @override
  String get hintFullName => 'E.g.: John Smith';

  @override
  String get hintCnpj => 'E.g.: 00.000.000/0000-00';

  @override
  String get hintDate => 'E.g.: 01/01/2023';

  @override
  String get hintCompanyName => 'E.g.: Smith Trading Ltd.';

  @override
  String get listEmptySubMessage => 'Empty list.';

  @override
  String listEmptySemantic(String message) {
    return 'Empty list. $message';
  }

  @override
  String errorWithMessage(String error) {
    return 'Error: $error';
  }

  @override
  String get personTypeIndividual => 'Individual';

  @override
  String get personTypeCompany => 'Company';

  @override
  String get personRegistrationTitle => 'Person registration';

  @override
  String get personRegistrationSuccess => 'Registration completed successfully!';

  @override
  String get personValidateData => 'Validate data';

  @override
  String personDeleteConfirm(String name) {
    return 'Do you really want to delete \"$name\"?';
  }

  @override
  String get customerEditTitle => 'Edit individual';

  @override
  String get customerDeleteTitle => 'Delete individual';

  @override
  String get companyEditTitle => 'Edit company';

  @override
  String get companyDeleteTitle => 'Delete company';

  @override
  String get companyEditNameHint => 'E.g.: Department Store Inc.';

  @override
  String get customerListEmpty => 'No individuals registered.';

  @override
  String get companyListEmpty => 'No companies registered.';

  @override
  String customerListSubtitle(String cpf, String email, String phone) {
    return 'CPF: $cpf • Email: $email • Phone: $phone';
  }

  @override
  String companyListSubtitle(String cnpj, String email, String phone) {
    return 'CNPJ: $cnpj • Email: $email • Phone: $phone';
  }

  @override
  String get salesInvoiceTitle => 'Invoice registration';

  @override
  String get salesInvoiceNumberLabel => 'Invoice number';

  @override
  String get salesInvoiceNumberFieldName => 'Invoice number';

  @override
  String get salesInvoiceNumberHint => 'E.g.: 123456';

  @override
  String get salesAutoNumberDisable => 'Turn off automatic numbering';

  @override
  String get salesAutoNumberEnable => 'Generate number automatically';

  @override
  String get salesTypeExit => 'Outgoing (Sale)';

  @override
  String get salesTypeEntry => 'Incoming (Purchase)';

  @override
  String get salesPersonLabel => 'Customer or company';

  @override
  String get salesPersonRequired => 'Select a customer or company';

  @override
  String get salesPaymentMethodLabel => 'Payment method';

  @override
  String get salesPaymentMethodHint => 'E.g.: Cash, Card, Pix';

  @override
  String get salesPaymentMethodRequired => 'Select a payment method';

  @override
  String get salesItemsTitle => 'Items';

  @override
  String get salesAddItem => 'Add item';

  @override
  String get salesNoItems => 'No items added';

  @override
  String get salesNoItemsSub => 'Item list is empty.';

  @override
  String get salesNoItemsSemantic => 'Item list is empty. No items added.';

  @override
  String get salesSaveInvoice => 'Save invoice';

  @override
  String get salesRemoveItemTitle => 'Remove item';

  @override
  String salesRemoveItemConfirm(String product) {
    return 'Are you sure you want to remove the item \"$product\" from the invoice?';
  }

  @override
  String get salesConfirmRemovalTitle => 'Confirm removal';

  @override
  String salesConfirmRemovalMessage(String product) {
    return 'Are you sure you want to remove $product from the invoice?';
  }

  @override
  String salesLineSemantic(String product, int quantity, String price) {
    return '$product, $quantity times $price';
  }

  @override
  String salesLineSubtitle(int quantity, String price) {
    return '${quantity}x $price';
  }

  @override
  String salesQuantityTitle(String product) {
    return 'Quantity of $product';
  }

  @override
  String get salesQuantityLabel => 'Quantity';

  @override
  String salesStockAvailable(int count) {
    return 'Available stock: $count';
  }

  @override
  String salesStockCurrent(int count) {
    return 'Current stock: $count';
  }

  @override
  String get salesNoStockAvailable => 'No stock available';

  @override
  String get salesTotalValue => 'Total value';

  @override
  String get salesTotalValueColon => 'Total value:';

  @override
  String salesTotalSemantic(String total) {
    return 'Total value: $total';
  }

  @override
  String get salesSelectProductTitle => 'Select product';

  @override
  String get salesNoProductsAvailable => 'No products available';

  @override
  String get salesNoProductsToAdd => 'There are no products to add.';

  @override
  String get salesNoProductsSemantic => 'There are no products to add. No products available.';

  @override
  String salesAddProductSemantic(String product, String price, int stock) {
    return 'Add product: $product, price: $price, stock: $stock';
  }

  @override
  String get salesAddProductHint => 'Add product to the invoice';

  @override
  String salesProductSubtitle(String price, int stock) {
    return '$price - Stock: $stock';
  }

  @override
  String salesLoadInvoicesError(String message) {
    return 'Error loading invoices! $message';
  }

  @override
  String salesLoadProductsError(String message) {
    return 'Error loading products! $message';
  }

  @override
  String salesSavedSuccess(String number) {
    return 'Invoice \"$number\" registered successfully!';
  }

  @override
  String get salesTotalSalesValue => 'Total sales value';

  @override
  String salesInvoiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invoices',
      one: '1 invoice',
    );
    return '$_temp0';
  }

  @override
  String get salesEmptyInvoices => 'No invoices registered';

  @override
  String get salesEmptyInvoicesSub => 'Invoice list is empty.';

  @override
  String get salesEmptyInvoicesSemantic => 'Invoice list is empty. No invoices registered.';

  @override
  String get salesLoadingSales => 'Loading sales...';

  @override
  String get salesLoadingProducts => 'Loading products...';

  @override
  String get salesNewInvoice => 'New invoice';

  @override
  String get salesWaitForData => 'Wait for the data to finish loading to continue.';

  @override
  String get salesNoPeopleRegistered => 'Error: No customer or company registered!';

  @override
  String get salesNoProductsRegistered => 'Error: No product registered!';

  @override
  String salesInvoiceShort(String number) {
    return 'Invoice $number';
  }

  @override
  String salesInvoiceId(String id) {
    return 'ID: $id';
  }

  @override
  String salesItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String salesCardSemantic(
    String number,
    String customer,
    String date,
    String items,
    String total,
  ) {
    return 'Invoice $number, Customer: $customer, Date: $date, $items, Total value: $total';
  }

  @override
  String get salesViewDetailsHint => 'View invoice details';

  @override
  String get salesCustomer => 'Customer';

  @override
  String get salesCompany => 'Company';

  @override
  String get salesIssueDate => 'Issue date';

  @override
  String salesItemsWithCount(int count) {
    return 'Items ($count)';
  }

  @override
  String salesItemSemantic(int quantity, String product, String total) {
    return '$quantity times $product, $total';
  }

  @override
  String get fieldTotal => 'Total';

  @override
  String get noRecordsFound => 'No records found.';

  @override
  String get notInformed => 'Not provided';

  @override
  String labelWithValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navRegister => 'Registration';

  @override
  String get navSales => 'Sales';

  @override
  String get navReports => 'Reports';

  @override
  String get navSettings => 'Settings';

  @override
  String get routeSalesPurchaseCharts => 'Sales and Purchases Charts';

  @override
  String get routePersonList => 'People List';

  @override
  String get routeProductList => 'Product List';

  @override
  String get routeSalesInvoice => 'Sales Invoice';

  @override
  String get routePersonRegistration => 'Person Registration';

  @override
  String get routeCustomerEdit => 'Edit Individual';

  @override
  String get routeCompanyEdit => 'Edit Company';

  @override
  String get routeProductRegistration => 'Product Registration';

  @override
  String get routeProductDetail => 'Product Details';

  @override
  String get routeCategoryManagement => 'Category Management';

  @override
  String get routeSystemLogs => 'System Logs';

  @override
  String get routeLogsAnalytics => 'Logs Analytics';

  @override
  String get routeSystemConfig => 'System Settings';

  @override
  String get routeUsers => 'Users';

  @override
  String get routeIssuerConfig => 'Issuing Company';

  @override
  String get hostTabPeople => 'People';

  @override
  String get hostTabProducts => 'Products';

  @override
  String get hostRegisterPerson => 'Register Person';

  @override
  String get hostRegisterProduct => 'Register Product';

  @override
  String get homeWelcome => 'Welcome!';

  @override
  String get homeLicenseTitle => 'System License';

  @override
  String get homeActivationKey => 'Activation Key';

  @override
  String get homeActivationKeyHint => 'E.g.: ABCD-1234-WXYZ-5678';

  @override
  String get homeActivate => 'Activate';

  @override
  String homeValidUntil(String date) {
    return 'Valid until: $date';
  }

  @override
  String get homeKeyRequired => 'Please enter a valid key.';

  @override
  String get homeKeyActivated => 'Key activated successfully!';

  @override
  String get reportsExportTitle => 'Export Report';

  @override
  String get reportsTabInvoices => 'Invoices';

  @override
  String reportsProductsCount(int count) {
    return 'Products ($count)';
  }

  @override
  String get reportsNoProducts => 'No products registered';

  @override
  String get reportsProductListEmpty => 'Product list is empty.';

  @override
  String get reportsProductListEmptySemantic => 'Product list is empty. No products registered.';

  @override
  String get reportsNoCategory => 'No category';

  @override
  String reportsCategoryNumber(int id) {
    return 'Category #$id';
  }

  @override
  String reportsInvoiceSemantic(String number, String destination, String date, String total) {
    return 'Invoice $number, Destination: $destination, Date: $date, Total value: $total';
  }

  @override
  String get reportsViewInvoiceDetails => 'View invoice details';

  @override
  String reportsInvoiceShort(String number) {
    return 'Inv. $number';
  }

  @override
  String reportsSectionCount(String title, int count) {
    return '$title ($count)';
  }

  @override
  String get reportsNoMovements => 'No movements recorded.';

  @override
  String get reportsNoMovementsSemantic => 'No movements recorded. No records found.';

  @override
  String reportsMovementSemantic(
    String number,
    String customer,
    String date,
    int quantity,
    String unitPrice,
    String total,
  ) {
    return 'Invoice $number, Customer $customer, Date $date, Quantity $quantity, Unit price $unitPrice, Total value $total';
  }

  @override
  String reportsMovementTitle(String number, String person) {
    return 'Inv. $number • $person';
  }

  @override
  String reportsMovementSubtitle(String date, int quantity, String unitPrice) {
    return '$date • Qty: $quantity • Unit: $unitPrice';
  }

  @override
  String reportsEntryInvoices(int count) {
    return 'Inbound Invoices ($count)';
  }

  @override
  String reportsExitInvoices(int count) {
    return 'Outbound Invoices ($count)';
  }

  @override
  String get reportsNoEntryInvoices => 'No inbound invoices registered';

  @override
  String get reportsNoExitInvoices => 'No outbound invoices registered';

  @override
  String get reportsListEmpty => 'Empty list.';

  @override
  String reportsListEmptySemantic(String message) {
    return 'Empty list. $message';
  }

  @override
  String reportsProductCode(String code) {
    return 'Code: $code';
  }

  @override
  String reportsProductCategory(String category) {
    return 'Category: $category';
  }

  @override
  String reportsProductPrice(String price) {
    return 'Price: $price';
  }

  @override
  String reportsCurrentStock(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count units',
      one: '1 unit',
    );
    return 'Current stock: $_temp0';
  }

  @override
  String get reportsProductEntries => 'Product inbound';

  @override
  String get reportsProductExits => 'Product outbound';

  @override
  String get reportsMovementSummary => 'Movement Summary';

  @override
  String get reportsEntries => 'Inbound';

  @override
  String get reportsExits => 'Outbound';

  @override
  String get reportsBalance => 'Balance';

  @override
  String reportsUnitsShort(int count) {
    return '$count units';
  }

  @override
  String reportsProductSemantic(
    String name,
    String code,
    String category,
    int stock,
    String price,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      stock,
      locale: localeName,
      other: '$stock units',
      one: '1 unit',
    );
    return 'Product: $name, Code: $code, Category: $category, Stock: $_temp0, Price: $price';
  }

  @override
  String get reportsViewProductDetails => 'View product details';

  @override
  String reportsProductSubtitle(String code, String category) {
    return 'Code: $code\nCategory: $category';
  }

  @override
  String reportsSummaryCardSemantic(String title, String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invoices',
      one: '1 invoice',
    );
    return '$title: $value. $_temp0';
  }

  @override
  String reportsInvoiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invoices',
      one: '1 invoice',
    );
    return '$_temp0';
  }

  @override
  String get reportsLowStock => 'Low stock';

  @override
  String get reportsOutOfStock => 'Out of stock';

  @override
  String reportsFilterSemantic(String title) {
    return 'Filter: $title';
  }

  @override
  String get reportsApplyFilter => 'Apply filter';

  @override
  String reportsSummaryLineSemantic(String label, String quantity, String value) {
    return '$label. $quantity. $value';
  }

  @override
  String get analyticsSale => 'Sale';

  @override
  String get analyticsPurchase => 'Purchase';

  @override
  String get analyticsSales => 'Sales';

  @override
  String get analyticsPurchases => 'Purchases';

  @override
  String get analyticsProducts => 'Products';

  @override
  String analyticsPointSemantic(String date, String sales, String purchases, int count) {
    return 'Date: $date. Sales: $sales. Purchases: $purchases. Products moved: $count';
  }

  @override
  String analyticsProductsMoved(int count) {
    return 'Products moved: $count';
  }

  @override
  String get analyticsChartNoValues => 'No values to display in the chart.';

  @override
  String get analyticsDonutTitle => 'Distribution: Sales vs. Purchases';

  @override
  String analyticsDonutSemanticEmpty(String message) {
    return 'Distribution chart: $message';
  }

  @override
  String analyticsDonutSemantic(
    String total,
    String sales,
    String salesPercent,
    String purchases,
    String purchasesPercent,
  ) {
    return 'Sales and purchases distribution chart. Total: $total. Sales: $sales ($salesPercent%). Purchases: $purchases ($purchasesPercent%).';
  }

  @override
  String get analyticsDonutZoom => 'Enlarge distribution chart';

  @override
  String analyticsValueWithPercent(String value, String percent) {
    return '$value • $percent%';
  }

  @override
  String get analyticsSortRecent => 'Recent';

  @override
  String get analyticsSortOldest => 'Oldest';

  @override
  String get analyticsGroupByDate => 'By Date';

  @override
  String get analyticsGroupByProduct => 'By Product';

  @override
  String get analyticsItemsByDate => 'Items moved by date';

  @override
  String get analyticsNoData => 'No data to display.';

  @override
  String analyticsBarSemantic(String date, int count) {
    return 'Date: $date. Products moved: $count';
  }

  @override
  String get analyticsEmptyByDate => 'No data found by date.';

  @override
  String get analyticsEmptyByProduct => 'No data found by product.';

  @override
  String get analyticsReload => 'Reload';

  @override
  String get personCpfInvalidLength => 'CPF must have 11 digits';

  @override
  String get personCnpjInvalidLength => 'CNPJ must have 14 digits';

  @override
  String get customerSaveError => 'Error saving customer.';

  @override
  String get companySaveError => 'Error saving company.';

  @override
  String get customerDeleteSuccess => 'Individual deleted successfully.';

  @override
  String get customerUpdateSuccess => 'Individual updated successfully.';

  @override
  String get customerDeleteFailed => 'Could not delete the individual.';

  @override
  String get customerUpdateFailed => 'Could not update the individual.';

  @override
  String get companyDeleteSuccess => 'Company deleted successfully.';

  @override
  String get companyUpdateSuccess => 'Company updated successfully.';

  @override
  String get companyDeleteFailed => 'Could not delete the company.';

  @override
  String get companyUpdateFailed => 'Could not update the company.';

  @override
  String get settingsBackupNoDirectory => 'No directory selected for backup.';

  @override
  String get settingsRestoreNoDirectory => 'No directory selected to restore the backup.';

  @override
  String settingsDirectoryPickError(String detail) {
    return 'Error selecting backup directory: $detail';
  }

  @override
  String get settingsUpdatedSuccess => 'Settings updated successfully!';

  @override
  String get settingsBackupSuccess => 'Backup completed successfully!';

  @override
  String get settingsRestoredToDefaultSuccess => 'Settings restored to defaults successfully!';

  @override
  String get settingsBackupRestoredSuccess => 'Backup restored successfully!';

  @override
  String get usersAddFailed => 'Could not add the user.';

  @override
  String usersAddError(String detail) {
    return 'Failed to add user: $detail';
  }

  @override
  String get usersRemoveFailed => 'Failed to remove user.';

  @override
  String usersRemoveError(String detail) {
    return 'Failed to remove user: $detail';
  }

  @override
  String get usersUpdateFailed => 'Failed to update user.';

  @override
  String usersUpdateError(String detail) {
    return 'Failed to update user: $detail';
  }

  @override
  String get logsSystemClearFailed => 'Failed to clear system logs.';

  @override
  String get logsSystemLoadFailed => 'Failed to load system logs.';

  @override
  String productsAddError(String detail) {
    return 'Error adding product: $detail';
  }

  @override
  String get productsAddFailed => 'Error adding product: operation failed';

  @override
  String productsLoadError(String detail) {
    return 'Error loading products: $detail';
  }

  @override
  String productsDeleteError(String detail) {
    return 'Error deleting product: $detail';
  }

  @override
  String productsDeleteReloadError(String detail) {
    return 'Error loading products after deletion: $detail';
  }

  @override
  String productsUpdateError(String detail) {
    return 'Error updating product: $detail';
  }

  @override
  String productsUpdateReloadError(String detail) {
    return 'Error loading products after update: $detail';
  }

  @override
  String productsFindError(String detail) {
    return 'Error finding product: $detail';
  }

  @override
  String productsFindNotImplemented(String name) {
    return 'Feature not implemented: $name';
  }

  @override
  String reportsLoadCategoriesError(String detail) {
    return 'Error loading categories: $detail';
  }

  @override
  String reportsLoadEntryInvoicesError(String detail) {
    return 'Error loading entry invoices: $detail';
  }

  @override
  String reportsLoadExitInvoicesError(String detail) {
    return 'Error loading exit invoices: $detail';
  }

  @override
  String reportsLoadProductsError(String detail) {
    return 'Error loading products: $detail';
  }

  @override
  String salesInsufficientStock(int available) {
    return 'Insufficient stock! Available: $available';
  }

  @override
  String get salesAddAtLeastOneItem => 'Error: Add at least one item!';

  @override
  String salesLoadCustomersError(String detail) {
    return 'Error loading customers: $detail';
  }

  @override
  String salesLoadSalesError(String detail) {
    return 'Error loading sales: $detail';
  }

  @override
  String salesLoadCompaniesError(String detail) {
    return 'Error loading companies: $detail';
  }

  @override
  String get systemConfigSelectPaymentMethod => 'Select at least one payment type.';

  @override
  String get systemConfigDuplicatePaymentMethods =>
      'There are duplicate payment types in the selection.';

  @override
  String get systemConfigAddAtLeastOneUnit => 'Add at least one unit of measure.';

  @override
  String repositoryLoadFailed(String entity) {
    String _temp0 = intl.Intl.selectLogic(entity, {
      'analytics': 'analytics',
      'category': 'categories',
      'company': 'companies',
      'configuration': 'settings',
      'customer': 'customers',
      'entryInvoice': 'entry invoices',
      'exitInvoice': 'exit invoices',
      'log': 'logs',
      'product': 'products',
      'sale': 'sales',
      'user': 'users',
      'other': 'data',
    });
    return 'Error loading $_temp0';
  }

  @override
  String repositoryRecordFailed(String operation, String entity) {
    String _temp0 = intl.Intl.selectLogic(operation, {
      'find': 'finding',
      'create': 'saving',
      'update': 'updating',
      'delete': 'deleting',
      'other': 'processing',
    });
    String _temp1 = intl.Intl.selectLogic(entity, {
      'analytics': 'analytics',
      'category': 'category',
      'company': 'company',
      'configuration': 'settings',
      'customer': 'customer',
      'entryInvoice': 'entry invoice',
      'exitInvoice': 'exit invoice',
      'log': 'log',
      'product': 'product',
      'sale': 'sale',
      'user': 'user',
      'other': 'record',
    });
    return 'Error $_temp0 $_temp1';
  }

  @override
  String repositoryOperationFailed(String operation) {
    String _temp0 = intl.Intl.selectLogic(operation, {
      'clearData': 'Error clearing all system data',
      'clearOldLogs': 'Error clearing old logs',
      'backup': 'Error creating the backup',
      'restoreBackup': 'Error restoring the backup',
      'restoreDefaults': 'Error restoring the default settings',
      'exportConfiguration': 'Error exporting the settings',
      'importConfiguration': 'Error importing the settings',
      'generateInvoiceNumber': 'Error generating the invoice number',
      'nextId': 'Error getting the next ID',
      'other': 'Error completing the operation',
    });
    return '$_temp0';
  }

  @override
  String repositoryErrorDetail(String message, String detail) {
    return '$message: $detail';
  }

  @override
  String repositoryNotFound(String entity) {
    String _temp0 = intl.Intl.selectLogic(entity, {
      'analytics': 'Analytics not found',
      'category': 'Category not found',
      'company': 'Company not found',
      'configuration': 'Settings not found',
      'customer': 'Customer not found',
      'entryInvoice': 'Entry invoice not found',
      'exitInvoice': 'Exit invoice not found',
      'log': 'Log not found',
      'product': 'Product not found',
      'sale': 'Sale not found',
      'user': 'User not found',
      'other': 'Record not found',
    });
    return '$_temp0';
  }

  @override
  String repositoryNotFoundWithKey(String entity, String key) {
    String _temp0 = intl.Intl.selectLogic(entity, {
      'analytics': 'Analytics $key not found',
      'category': 'Category $key not found',
      'company': 'Company $key not found',
      'configuration': 'Settings $key not found',
      'customer': 'Customer $key not found',
      'entryInvoice': 'Entry invoice $key not found',
      'exitInvoice': 'Exit invoice $key not found',
      'log': 'Log $key not found',
      'product': 'Product $key not found',
      'sale': 'Sale $key not found',
      'user': 'User $key not found',
      'other': 'Record $key not found',
    });
    return '$_temp0';
  }

  @override
  String repositoryAlreadyExists(String entity, String key) {
    String _temp0 = intl.Intl.selectLogic(entity, {
      'category': 'A category named $key already exists',
      'company': 'A company with CNPJ $key already exists',
      'customer': 'A customer with CPF $key already exists',
      'product': 'A product with code $key already exists',
      'user': 'A user with $key already exists',
      'other': 'A record with $key already exists',
    });
    return '$_temp0';
  }

  @override
  String get repositoryCategoryInUse => 'This category cannot be removed because it has products';

  @override
  String repositoryInsufficientStock(String product) {
    return 'Insufficient stock for product $product';
  }

  @override
  String get repositoryBackupFailed => 'Could not complete the backup in the selected directory';

  @override
  String get repositoryInvalidData => 'Invalid data or unsupported format';

  @override
  String get repositoryCancelled => 'Operation cancelled';
}
