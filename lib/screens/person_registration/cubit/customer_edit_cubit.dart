import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:system_loja/core/interface/i_customer_repository.dart';
import 'package:system_loja/core/models/customer.dart';
import 'package:system_loja/core/utils/result_status.dart';
import 'package:system_loja/screens/person_registration/cubit/customer_edit_state.dart';

class CustomerEditCubit extends Cubit<CustomerEditState> {
  CustomerEditCubit(this._repository) : super(const CustomerEditInitial());
  final ICustomerRepository _repository;

  Future<void> deleteCustomer(int id) async {
    emit(const CustomerEditLoading());
    final result = await _repository.deleteClient(id);

    switch (result) {
      case ResultSuccess(:final result):
        emit(
          result
              ? const CustomerEditDeleted()
              : const CustomerEditError(CustomerEditFailure.deleteFailed),
        );
      case ResultError(:final resultError):
        emit(CustomerEditError(CustomerEditFailure.repository, detail: resultError));
    }
  }

  Future<void> updateCustomer(Customer customer) async {
    emit(const CustomerEditLoading());
    final result = await _repository.updateCustomer(customer);

    switch (result) {
      case ResultSuccess(:final result):
        emit(
          result
              ? const CustomerEditSaved()
              : const CustomerEditError(CustomerEditFailure.updateFailed),
        );
      case ResultError(:final resultError):
        emit(CustomerEditError(CustomerEditFailure.repository, detail: resultError));
    }
  }
}
