import 'package:flutter/material.dart';
class ModelForm {
  final String Modelname;
  final String Modeladdress;

  ModelForm({required this.Modelname, required this.Modeladdress});
}

class ShowProvider extends ChangeNotifier {
  final List<ModelForm> _dataAdd = [];
  List<ModelForm> get dataList => _dataAdd;

  void addData(ModelForm model) {
    _dataAdd.add(model);
    notifyListeners();
  }

  void updateData(int index, ModelForm model) {
    _dataAdd[index] = model;
    notifyListeners();
  }

  void deleteData(int index) {
    _dataAdd.removeAt(index);
    notifyListeners();
  }
}
