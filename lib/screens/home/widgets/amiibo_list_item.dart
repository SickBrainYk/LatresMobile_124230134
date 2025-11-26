import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../models/amiibo_model.dart';
import '../../../../services/local_storage_service.dart';

class AmiiboListItem extends StatefulWidget {
  final Amiibo amiibo;
  final VoidCallback onTap;

  const AmiiboListItem({super.key, required this.amiibo, required this.onTap});

  @override
  State<AmiiboListItem> createState() => _AmiiboListItemState();
}

class _AmiiboListItemState extends State<AmiiboListItem>
    with WidgetsBindingObserver {
  bool isFavorite = false;
  final LocalStorageService _localStorageService = LocalStorageService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkFavoriteStatus();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _checkFavoriteStatus() async {
    bool status = await _localStorageService.isFavorite(widget.amiibo);
    if (mounted) {
      setState(() {
        isFavorite = status;
      });
    }
  }

  void _toggleFavorite() async {
    await _localStorageService.toggleFavorite(widget.amiibo);
    _checkFavoriteStatus();
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: widget.onTap,
      leading: SizedBox(
        width: 50,
        height: 50,
        child: CachedNetworkImage(
          imageUrl: widget.amiibo.image,
          placeholder: (context, url) =>
              const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          errorWidget: (context, url, error) => const Icon(Icons.error),
          fit: BoxFit.contain,
        ),
      ),
      title: Text(
        widget.amiibo.name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        '${widget.amiibo.amiiboSeries} - ${widget.amiibo.gameSeries}',
      ),
      trailing: IconButton(
        icon: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          color: isFavorite ? Colors.red : Colors.grey,
        ),
        onPressed: _toggleFavorite,
      ),
    );
  }
}
