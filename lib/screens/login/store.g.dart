// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$CreateUserStore on CreateUserStoreInstance, Store {
  final _$hasExceptionAtom = Atom(name: 'CreateUserStoreInstance.hasException');

  @override
  bool get hasException {
    _$hasExceptionAtom.context.enforceReadPolicy(_$hasExceptionAtom);
    _$hasExceptionAtom.reportObserved();
    return super.hasException;
  }

  @override
  set hasException(bool value) {
    _$hasExceptionAtom.context.conditionallyRunInAction(() {
      super.hasException = value;
      _$hasExceptionAtom.reportChanged();
    }, _$hasExceptionAtom, name: '${_$hasExceptionAtom.name}_set');
  }

  final _$createUserAsyncAction = AsyncAction('createUser');

  @override
  Future createUser(dynamic body) {
    return _$createUserAsyncAction.run(() => super.createUser(body));
  }

  final _$CreateUserStoreInstanceActionController =
      ActionController(name: 'CreateUserStoreInstance');

  @override
  dynamic init() {
    final _$actionInfo =
        _$CreateUserStoreInstanceActionController.startAction();
    try {
      return super.init();
    } finally {
      _$CreateUserStoreInstanceActionController.endAction(_$actionInfo);
    }
  }
}
