import 'package:flutter_test/flutter_test.dart';
import 'package:system_loja/core/models/activity_log.dart';
import 'package:system_loja/core/models/invoice_type.dart';
import 'package:system_loja/data/models/activity_log_data.dart';
import 'package:system_loja/data/models/address_data.dart';
import 'package:system_loja/data/models/category_data.dart';
import 'package:system_loja/data/models/company_data.dart';
import 'package:system_loja/data/models/customer_data.dart';
import 'package:system_loja/data/models/invoice_export_data.dart';
import 'package:system_loja/data/models/invoice_item_data.dart';
import 'package:system_loja/data/models/product_data.dart';

/// JSON roundtrip tests for the current import/export DTOs.
void main() {
  final registrationDate = DateTime.utc(2026, 1, 15, 10, 30);
  final lastUpdatedDate = DateTime.utc(2026, 1, 16, 11, 45);
  final issueDate = DateTime.utc(2026, 2, 1, 9);

  group('AddressData', () {
    test('fromJson(toJson()) restores every address field', () {
      const original = AddressData(
        street: 'Rua A, 123',
        zipCode: '01310-100',
        neighborhood: 'Bela Vista',
        city: 'São Paulo',
        state: 'SP',
      );

      final restored = AddressData.fromJson(original.toJson());

      expect(restored.street, original.street);
      expect(restored.zipCode, original.zipCode);
      expect(restored.neighborhood, original.neighborhood);
      expect(restored.city, original.city);
      expect(restored.state, original.state);
    });
  });

  group('CustomerData', () {
    test('fromJson(toJson()) restores customer fields and nested address', () {
      final original = CustomerData(
        id: 1,
        name: 'João Silva',
        cpf: '12345678900',
        phone: '11987654321',
        email: 'joao@email.com',
        address: const AddressData(
          street: 'Rua A, 123',
          zipCode: '01310-100',
          neighborhood: 'Bela Vista',
          city: 'São Paulo',
          state: 'SP',
        ),
        registrationDate: registrationDate,
        lastUpdatedDate: lastUpdatedDate,
      );

      final restored = CustomerData.fromJson(original.toJson());

      expect(restored.id, original.id);
      expect(restored.name, original.name);
      expect(restored.cpf, original.cpf);
      expect(restored.phone, original.phone);
      expect(restored.email, original.email);
      expect(restored.address.street, original.address.street);
      expect(restored.address.zipCode, original.address.zipCode);
      expect(restored.address.neighborhood, original.address.neighborhood);
      expect(restored.address.city, original.address.city);
      expect(restored.address.state, original.address.state);
      expect(restored.registrationDate, original.registrationDate);
      expect(restored.lastUpdatedDate, original.lastUpdatedDate);
    });
  });

  group('CompanyData', () {
    test('fromJson(toJson()) restores company fields and nested address', () {
      final original = CompanyData(
        id: 2,
        name: 'Fornecedor Teste',
        cnpj: '00000000000100',
        phone: '1133334444',
        email: 'contato@fornecedor.com',
        address: const AddressData(street: 'Av. Industrial, 50', city: 'Campinas', state: 'SP'),
        registrationDate: registrationDate,
        lastUpdatedDate: lastUpdatedDate,
      );

      final restored = CompanyData.fromJson(original.toJson());

      expect(restored.id, original.id);
      expect(restored.name, original.name);
      expect(restored.cnpj, original.cnpj);
      expect(restored.phone, original.phone);
      expect(restored.email, original.email);
      expect(restored.address.street, original.address.street);
      expect(restored.address.city, original.address.city);
      expect(restored.address.state, original.address.state);
      expect(restored.registrationDate, original.registrationDate);
      expect(restored.lastUpdatedDate, original.lastUpdatedDate);
    });
  });

  group('CategoryData', () {
    test('fromJson(toJson()) restores category fields', () {
      final original = CategoryData(
        id: 3,
        name: 'Eletrônicos',
        description: 'Produtos eletrônicos e tecnologia',
        registrationDate: registrationDate,
        lastUpdatedDate: lastUpdatedDate,
      );

      final restored = CategoryData.fromJson(original.toJson());

      expect(restored.id, original.id);
      expect(restored.name, original.name);
      expect(restored.description, original.description);
      expect(restored.registrationDate, original.registrationDate);
      expect(restored.lastUpdatedDate, original.lastUpdatedDate);
    });
  });

  group('ProductData', () {
    test('fromJson(toJson()) restores product fields including categoryId', () {
      final original = ProductData(
        id: 1,
        name: 'Notebook Dell',
        description: 'Notebook Dell Inspiron 15',
        price: 3500,
        stockQuantity: 10,
        categoryId: 3,
        code: 'NOTE-001',
        registrationDate: registrationDate,
        lastUpdatedDate: lastUpdatedDate,
      );

      final restored = ProductData.fromJson(original.toJson());

      expect(restored.id, original.id);
      expect(restored.name, original.name);
      expect(restored.description, original.description);
      expect(restored.price, original.price);
      expect(restored.stockQuantity, original.stockQuantity);
      expect(restored.categoryId, original.categoryId);
      expect(restored.code, original.code);
      expect(restored.registrationDate, original.registrationDate);
      expect(restored.lastUpdatedDate, original.lastUpdatedDate);
    });
  });

  group('InvoiceItemData', () {
    test('fromJson(toJson()) restores invoice item fields', () {
      const original = InvoiceItemData(
        productId: 1,
        productName: 'Notebook Dell',
        productCode: 'NOTE-001',
        quantity: 2,
        unitPrice: 3500,
      );

      final restored = InvoiceItemData.fromJson(original.toJson());

      expect(restored.productId, original.productId);
      expect(restored.productName, original.productName);
      expect(restored.productCode, original.productCode);
      expect(restored.quantity, original.quantity);
      expect(restored.unitPrice, original.unitPrice);
    });
  });

  group('InvoiceExportData', () {
    test('fromJson(toJson()) restores an exit invoice and nested items', () {
      final original = InvoiceExportData(
        id: 1,
        registrationDate: registrationDate,
        lastUpdatedDate: lastUpdatedDate,
        data: InvoiceDataExport(
          invoiceNumber: 'NF-001',
          customerId: 1,
          customerName: 'João Silva',
          customerCpf: '12345678900',
          items: const [
            InvoiceItemData(
              productId: 1,
              productName: 'Notebook Dell',
              productCode: 'NOTE-001',
              quantity: 2,
              unitPrice: 3500,
            ),
          ],
          paymentMethod: 'Cartão de Crédito',
          issueDate: issueDate,
        ),
      );

      final restored = InvoiceExportData.fromJson(original.toJson());

      expect(restored.id, original.id);
      expect(restored.registrationDate, original.registrationDate);
      expect(restored.lastUpdatedDate, original.lastUpdatedDate);
      expect(restored.data.invoiceNumber, original.data.invoiceNumber);
      expect(restored.data.customerId, original.data.customerId);
      expect(restored.data.customerName, original.data.customerName);
      expect(restored.data.customerCpf, original.data.customerCpf);
      expect(restored.data.paymentMethod, original.data.paymentMethod);
      expect(restored.data.issueDate, original.data.issueDate);
      expect(restored.data.type, InvoiceType.exit);
      expect(restored.data.items, hasLength(1));
      expect(restored.data.items[0].productName, 'Notebook Dell');
      expect(restored.data.items[0].quantity, 2);
      expect(restored.data.items[0].unitPrice, 3500);
    });

    test('fromJson(toJson()) restores an entry invoice linked to a company', () {
      final original = InvoiceExportData(
        id: 2,
        registrationDate: registrationDate,
        lastUpdatedDate: lastUpdatedDate,
        data: InvoiceDataExport(
          invoiceNumber: 'NF-002',
          companyId: 2,
          companyName: 'Fornecedor Teste',
          companyCnpj: '00000000000100',
          items: const [
            InvoiceItemData(
              productId: 1,
              productName: 'Notebook Dell',
              productCode: 'NOTE-001',
              quantity: 1,
              unitPrice: 3500,
            ),
          ],
          paymentMethod: 'Pix',
          issueDate: issueDate,
          type: InvoiceType.entry,
        ),
      );

      final restored = InvoiceExportData.fromJson(original.toJson());

      expect(restored.data.invoiceNumber, original.data.invoiceNumber);
      expect(restored.data.companyId, original.data.companyId);
      expect(restored.data.companyName, original.data.companyName);
      expect(restored.data.companyCnpj, original.data.companyCnpj);
      expect(restored.data.type, InvoiceType.entry);
      expect(restored.data.items, hasLength(1));
      expect(restored.data.paymentMethod, 'Pix');
    });
  });

  group('ActivityLogData', () {
    test('fromJson(toJson()) restores activity log fields', () {
      final original = ActivityLogData(
        actionType: ActionType.criar,
        entity: 'Customer',
        userId: 1,
        userName: 'Admin',
        timestamp: registrationDate,
        details: 'Cliente criado',
        registrationDate: registrationDate,
        lastUpdatedDate: lastUpdatedDate,
      );

      final restored = ActivityLogData.fromJson(original.toJson());

      expect(restored.actionType, original.actionType);
      expect(restored.entity, original.entity);
      expect(restored.userId, original.userId);
      expect(restored.userName, original.userName);
      expect(restored.timestamp, original.timestamp);
      expect(restored.details, original.details);
      expect(restored.registrationDate, original.registrationDate);
      expect(restored.lastUpdatedDate, original.lastUpdatedDate);
    });
  });
}
