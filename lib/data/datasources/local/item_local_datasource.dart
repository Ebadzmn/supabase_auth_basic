import 'package:cart_project/domain/entities/item.dart';

class ItemLocalDatasource {
  final List<Item> _items = [
    Item(id: '1', name: 'Keyboard'),
    Item(id: '2', name: 'Mouse'),
    Item(id: '3', name: 'Headset'),
  ];

  Future <List<Item>> getItems() async {
    await Future.delayed(Duration(milliseconds: 300));
    return List<Item>.unmodifiable(_items);
  }

  Future<List<Item>> addItem(String name) async {
    await Future.delayed(Duration(milliseconds: 300));
    final newId = DateTime.now().millisecondsSinceEpoch.toString();
    _items.add(Item(id: newId, name: name));
    return List<Item>.unmodifiable(_items);
  }

  Future<List<Item>> removeItem(String id) async {
    await Future.delayed(Duration(milliseconds: 300));
    _items.removeWhere((e) => e.id == id);
    return List<Item>.unmodifiable(_items);
  }
}