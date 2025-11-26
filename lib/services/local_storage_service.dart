import 'package:hive_flutter/hive_flutter.dart';
import '../models/amiibo_model.dart';

class LocalStorageService {
  static const String _boxName = 'favoriteAmiibosBox';

  Future<Box<Amiibo>> _getAmiiboBox() async {
    return Hive.openBox<Amiibo>(_boxName);
  }

  Future<List<Amiibo>> getFavorites() async {
    final box = await _getAmiiboBox();

    return box.values.toList();
  }

  Future<bool> isFavorite(Amiibo amiibo) async {
    final box = await _getAmiiboBox();

    final key = '${amiibo.head}${amiibo.tail}';

    return box.containsKey(key);
  }

  Future<void> toggleFavorite(Amiibo amiibo) async {
    final box = await _getAmiiboBox();
    final key = '${amiibo.head}${amiibo.tail}';

    if (box.containsKey(key)) {
      await box.delete(key);
    } else {
      await box.put(key, amiibo);
    }
  }
}
