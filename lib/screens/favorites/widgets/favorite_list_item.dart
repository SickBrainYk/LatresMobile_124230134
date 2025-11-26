import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../models/amiibo_model.dart';

class FavoriteListItem extends StatelessWidget {
  final Amiibo amiibo;
  final VoidCallback onTap;

  const FavoriteListItem({
    super.key,
    required this.amiibo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: SizedBox(
        width: 50,
        height: 50,
        child: CachedNetworkImage(
          imageUrl: amiibo.image,
          placeholder: (context, url) =>
              const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          errorWidget: (context, url, error) => const Icon(Icons.error),
          fit: BoxFit.contain,
        ),
      ),
      title: Text(
        amiibo.name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text('${amiibo.amiiboSeries} - ${amiibo.gameSeries}'),
    );
  }
}
