import 'package:flutter/foundation.dart';
import 'package:lumen_kit/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:system_loja/core/constants/app_constants.dart';
import 'package:system_loja/core/models/product.dart';
import 'package:system_loja/screens/l10n/l10n.dart';
import 'package:system_loja/screens/products/widgets/product_category_widget.dart';
import 'package:system_loja/screens/utils/input_formatters.dart';
import 'package:system_loja/screens/utils/validators.dart';

/// Widget do formulário de cadastro de produto
///
/// Encapsula os campos de entrada e validações para criação de novos produtos.
class ProductForm extends StatefulWidget {
  const ProductForm({
    required this.formKey,
    required this.nomeController,
    required this.codigoController,
    required this.precoController,
    required this.estoqueController,
    required this.descricaoController,
    required this.onSubmit,
    required this.onCategoryChanged,
    super.key,
    this.selectedCategoryId,
    this.isLoading = false,
  });
  final GlobalKey<FormState> formKey;
  final TextEditingController nomeController;
  final TextEditingController codigoController;
  final TextEditingController precoController;
  final TextEditingController estoqueController;
  final TextEditingController descricaoController;
  final ValueChanged<bool> onSubmit;
  final int? selectedCategoryId;
  final ValueChanged<int?> onCategoryChanged;
  final bool isLoading;

  @override
  State<ProductForm> createState() => _ProductFormState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<GlobalKey<FormState>>('formKey', formKey));
    properties.add(DiagnosticsProperty<TextEditingController>('nomeController', nomeController));
    properties.add(
      DiagnosticsProperty<TextEditingController>('codigoController', codigoController),
    );
    properties.add(DiagnosticsProperty<TextEditingController>('precoController', precoController));
    properties.add(
      DiagnosticsProperty<TextEditingController>('estoqueController', estoqueController),
    );
    properties.add(
      DiagnosticsProperty<TextEditingController>('descricaoController', descricaoController),
    );
    properties.add(ObjectFlagProperty<ValueChanged<bool>>.has('onSubmit', onSubmit));
    properties.add(IntProperty('selectedCategoryId', selectedCategoryId));
    properties.add(
      ObjectFlagProperty<ValueChanged<int?>>.has('onCategoryChanged', onCategoryChanged),
    );
    properties.add(DiagnosticsProperty<bool>('isLoading', isLoading));
  }
}

class _ProductFormState extends State<ProductForm> {
  bool _generatedCode = false;

  @override
  Widget build(BuildContext context) => Form(
    key: widget.formKey,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.l10n.productsNew,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        LumenTextField(
          enabled: !widget.isLoading,
          controller: widget.nomeController,
          textInputAction: TextInputAction.next,
          textCapitalization: TextCapitalization.words,
          label: context.l10n.fieldRequiredMarker(context.l10n.productsFieldProductName),
          hint: context.l10n.productsHintName,
          icon: Icons.inventory_2,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return context.l10n.validationRequired(context.l10n.fieldName);
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        LumenTextField(
          enabled: !widget.isLoading,
          readOnly: _generatedCode,
          controller: widget.codigoController,
          textInputAction: TextInputAction.next,
          autocorrect: false,
          enableSuggestions: false,
          textCapitalization: TextCapitalization.characters,
          inputFormatters: [ProductCodeInputFormatter()],
          label: context.l10n.fieldRequiredMarker(context.l10n.fieldCode),
          hint: context.l10n.hintProductCode,
          icon: Icons.qr_code,
          suffix: LumenIconButton.ghost(
            tooltip: _generatedCode
                ? context.l10n.productsCodeAutoOff
                : context.l10n.productsCodeAutoOn,
            onPressed: widget.isLoading
                ? null
                : () {
                    setState(() {
                      _generatedCode = !_generatedCode;
                      widget.codigoController.text = switch (_generatedCode) {
                        true => kStringGenerate,
                        _ => '',
                      };
                    });
                  },
            icon: Icons.generating_tokens_outlined,
            accentColor: _generatedCode ? LumenThemeExt.of(context).palette.primary : null,
            size: 36,
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return context.l10n.validationRequired(context.l10n.fieldCode);
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: LumenTextField(
                enabled: !widget.isLoading,
                controller: widget.precoController,
                textInputAction: TextInputAction.next,
                label: context.l10n.fieldRequiredMarker(context.l10n.fieldPrice),
                icon: Icons.attach_money,
                hint: context.l10n.hintPrice,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [PriceInputFormatter()],
                validator: (value) => validatePrice(context.l10n, value),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: LumenTextField(
                enabled: !widget.isLoading,
                controller: widget.estoqueController,
                textInputAction: TextInputAction.next,
                label: context.l10n.fieldRequiredMarker(context.l10n.fieldStock),
                icon: Icons.inventory,
                hint: context.l10n.hintStock,
                keyboardType: TextInputType.number,
                inputFormatters: [QuantityInputFormatter()],
                validator: (value) => validateStock(context.l10n, value),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ProductCategoryWidget(
          selectedCategoryId: widget.selectedCategoryId,
          onChanged: widget.onCategoryChanged,
          enabled: !widget.isLoading,
        ),
        const SizedBox(height: 16),
        LumenTextField(
          enabled: !widget.isLoading,
          controller: widget.descricaoController,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          maxLength: Product.descriptionMaxLength,
          label: context.l10n.fieldDescription,
          hint: context.l10n.productsHintDescription,
          icon: Icons.description,
          minLines: 3,
          maxLines: null,
        ),
        const SizedBox(height: 24),
        LumenButton(
          onPressed: widget.isLoading ? null : () => widget.onSubmit(_generatedCode),
          icon: Icons.add,
          busy: widget.isLoading,
          label: widget.isLoading ? context.l10n.productsAdding : context.l10n.productsAddButton,
          expand: true,
        ),
      ],
    ),
  );
}
