import 'package:flutter/material.dart';
import '../../../models/amiibo_model.dart';
import '../../../services/local_storage_service.dart';
import '../details/detail_screen.dart';
import 'widgets/favorite_list_item.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  List<Amiibo> _favorites = [];
  final LocalStorageService _localStorageService = LocalStorageService();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await _localStorageService.getFavorites();
    if (mounted) {
      setState(() {
        _favorites = favorites;
        _isLoading = false;
      });
    }
  }

  void _removeFavorite(Amiibo amiibo) async {
    await _localStorageService.toggleFavorite(amiibo);
    _loadFavorites();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${amiibo.name} removed from favorites',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _favorites.isEmpty
              ? const Center(child: Text('You have no favorite Amiibos.'))
              : ListView.builder(
                  itemCount: _favorites.length,
                  itemBuilder: (context, index) {
                    final amiibo = _favorites[index];
                    return Dismissible(
                      key: Key(
                        amiibo.head + amiibo.tail,
                      ),
                      direction: DismissDirection.endToStart,
                      onDismissed: (direction) {
                        _removeFavorite(amiibo);
                      },
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      child: FavoriteListItem(
                        amiibo: amiibo,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DetailScreen(amiibo: amiibo),
                            ),
                          ).then(
                            (_) => _loadFavorites(),
                          );
                        },
                      ),
                    );
                  },
                ),
    );
  }
}
