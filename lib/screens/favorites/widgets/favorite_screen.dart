import 'package:flutter/material.dart';
import '../../../models/amiibo_model.dart';
import '../../../services/local_storage_service.dart';
import '../../details/detail_screen.dart';
import 'favorite_list_item.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  List<Amiibo> _favorites = [];
  // LocalStorageService sekarang menggunakan Hive
  final LocalStorageService _localStorageService = LocalStorageService();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Pemuatan awal saat widget pertama kali dibuat
    _loadFavorites();
  }

  // Penting: didChangeDependencies dipanggil ketika dependencies berubah (misalnya,
  // saat kembali dari DetailScreen atau berpindah tab BottomNav). Ini memastikan
  // daftar favorit selalu segar.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Memuat ulang favorit setiap kali screen ini menjadi aktif
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    // Menggunakan getFavorites() yang sudah diimplementasikan dengan Hive
    final favorites = await _localStorageService.getFavorites();

    // Karena kita akan memanggil ini di didChangeDependencies dan initState,
    // kita pastikan setState hanya terjadi jika ada perubahan nyata
    if (mounted &&
        (_favorites.length != favorites.length ||
            !_favorites.every((e) => favorites.contains(e)))) {
      setState(() {
        _favorites = favorites; // Terdapat List data favorite
        _isLoading = false;
      });
    } else if (mounted && _isLoading) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _removeFavorite(Amiibo amiibo) async {
    // Menggunakan toggleFavorite() yang sekarang menghapus item di Hive
    await _localStorageService.toggleFavorite(amiibo);

    // Muat ulang data untuk memperbarui UI
    _loadFavorites();

    // Tampilkan snackbar ketika item sudah dihapus
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            '${amiibo.name} removed from favorites'), // Sanity removed from fasttes
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'), // AppBar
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
                      // Favorite bisa dihapus dengan cara swipe
                      // Gunakan head+tail sebagai key unik
                      key: Key('${amiibo.head}${amiibo.tail}'),
                      direction: DismissDirection
                          .startToEnd, // Swipe ke kiri atau ke kanan
                      onDismissed: (direction) {
                        _removeFavorite(amiibo);
                      },
                      // Visual feedback saat swipe ke kanan
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      // Visual feedback saat swipe ke kiri
                      secondaryBackground: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      child: FavoriteListItem(
                        amiibo: amiibo,
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DetailScreen(amiibo: amiibo),
                            ),
                          );
                          // Ketika kembali dari detail, didChangeDependencies akan memuat ulang data
                          _loadFavorites();
                        },
                      ),
                    );
                  },
                ),
    );
  }
}
