import 'package:system_loja/core/models/address.dart';
import 'package:system_loja/core/models/company.dart';
import 'package:system_loja/core/models/customer.dart';

/// Representa os dados digitados no formulário de cadastro de pessoa.
class PersonRegistrationFormData {
  const PersonRegistrationFormData({
    required this.personType,
    required this.name,
    required this.document,
    required this.email,
    required this.phone,
    required this.street,
    required this.zipCode,
    required this.neighborhood,
    required this.city,
    required this.state,
  });

  /// Armazena o tipo de pessoa selecionado.
  final PersonType personType;

  /// Armazena o nome da pessoa ou razão social.
  final String name;

  /// Armazena o documento sem máscara.
  final String document;

  /// Armazena o e-mail informado.
  final String email;

  /// Armazena o telefone informado.
  final String phone;

  /// Armazena a rua informada no endereço.
  final String street;

  /// Armazena o CEP informado no endereço.
  final String zipCode;

  /// Armazena o bairro informado no endereço.
  final String neighborhood;

  /// Armazena a cidade informada no endereço.
  final String city;

  /// Armazena o estado informado no endereço.
  final String state;

  Company retrieveCompany() => Company(
    name: name,
    cnpj: document,
    email: email,
    phone: phone,
    address: Address(
      street: street,
      zipCode: zipCode,
      neighborhood: neighborhood,
      city: city,
      state: state,
    ),
  );

  Customer retrieveCustomer() => Customer(
    name: name,
    cpf: document,
    email: email,
    phone: phone,
    address: Address(
      street: street,
      zipCode: zipCode,
      neighborhood: neighborhood,
      city: city,
      state: state,
    ),
  );
}

/// Define os tipos de pessoa suportados na tela de cadastro.
enum PersonType { individual, company }
