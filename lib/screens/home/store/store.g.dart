// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$HomeStore on HomeStoreInstance, Store {
  final _$vendorDataAtom = Atom(name: 'HomeStoreInstance.vendorData');

  @override
  List<Vendor> get vendorData {
    _$vendorDataAtom.context.enforceReadPolicy(_$vendorDataAtom);
    _$vendorDataAtom.reportObserved();
    return super.vendorData;
  }

  @override
  set vendorData(List<Vendor> value) {
    _$vendorDataAtom.context.conditionallyRunInAction(() {
      super.vendorData = value;
      _$vendorDataAtom.reportChanged();
    }, _$vendorDataAtom, name: '${_$vendorDataAtom.name}_set');
  }

  final _$hasExceptionAtom = Atom(name: 'HomeStoreInstance.hasException');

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

  final _$hasConnectionAtom = Atom(name: 'HomeStoreInstance.hasConnection');

  @override
  bool get hasConnection {
    _$hasConnectionAtom.context.enforceReadPolicy(_$hasConnectionAtom);
    _$hasConnectionAtom.reportObserved();
    return super.hasConnection;
  }

  @override
  set hasConnection(bool value) {
    _$hasConnectionAtom.context.conditionallyRunInAction(() {
      super.hasConnection = value;
      _$hasConnectionAtom.reportChanged();
    }, _$hasConnectionAtom, name: '${_$hasConnectionAtom.name}_set');
  }

  final _$areaAtom = Atom(name: 'HomeStoreInstance.area');

  @override
  String get area {
    _$areaAtom.context.enforceReadPolicy(_$areaAtom);
    _$areaAtom.reportObserved();
    return super.area;
  }

  @override
  set area(String value) {
    _$areaAtom.context.conditionallyRunInAction(() {
      super.area = value;
      _$areaAtom.reportChanged();
    }, _$areaAtom, name: '${_$areaAtom.name}_set');
  }

  final _$HomeStoreInstanceActionController =
      ActionController(name: 'HomeStoreInstance');

  @override
  dynamic init() {
    final _$actionInfo = _$HomeStoreInstanceActionController.startAction();
    try {
      return super.init();
    } finally {
      _$HomeStoreInstanceActionController.endAction(_$actionInfo);
    }
  }

  @override
  dynamic updateArea(dynamic val) {
    final _$actionInfo = _$HomeStoreInstanceActionController.startAction();
    try {
      return super.updateArea(val);
    } finally {
      _$HomeStoreInstanceActionController.endAction(_$actionInfo);
    }
  }

  @override
  dynamic getVendorDetails() {
    final _$actionInfo = _$HomeStoreInstanceActionController.startAction();
    try {
      return super.getVendorDetails();
    } finally {
      _$HomeStoreInstanceActionController.endAction(_$actionInfo);
    }
  }
}
