import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/vault_item.dart';

class VaultProvider extends ChangeNotifier {
  final Box<VaultItem> _box = Hive.box<VaultItem>('vault');

  List<VaultItem> get items => _box.values.toList();

  void addItem(String title, String secret) {
    _box.add(VaultItem(title: title, secret: secret));
    notifyListeners();
  }

  void deleteItem(int index) {
    _box.deleteAt(index);
    notifyListeners();
  }
}
