import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import '../../../../models/amiibo_model.dart';
import '../../../../services/local_storage_service.dart';

class DetailScreen extends StatefulWidget {
  final Amiibo amiibo;

  const DetailScreen({super.key, required this.amiibo});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool isFavorite = false;
  final LocalStorageService _localStorageService = LocalStorageService();

  @override
  void initState() {
    super.initState();
    _checkFavoriteStatus();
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
    bool newStatus = await _localStorageService.isFavorite(widget.amiibo);
    if (mounted) {
      setState(() {
        isFavorite = newStatus;
      });
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          newStatus
              ? '${widget.amiibo.name} added to favorites'
              : '${widget.amiibo.name} removed from favorites',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(flex: 5, child: Text(value)),
        ],
      ),
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('yyyy-MM-dd').format(date);
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Amiibo Details'),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CachedNetworkImage(
                  imageUrl: widget.amiibo.image,
                  height: 200,
                  fit: BoxFit.contain,
                  placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.error, size: 50),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.amiibo.name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 32),
            Column(
              children: [
                _buildDetailRow(
                  'Amiibo Series',
                  widget.amiibo.amiiboSeries,
                ),
                _buildDetailRow(
                  'Character',
                  widget.amiibo.character,
                ),
                _buildDetailRow(
                  'Game Series',
                  widget.amiibo.gameSeries,
                ),
                _buildDetailRow('Type', widget.amiibo.type),
                _buildDetailRow('Head', widget.amiibo.head),
                _buildDetailRow('Tail', widget.amiibo.tail),
              ],
            ),
            const Divider(height: 32),
            const Text(
              'Release Dates',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 8),
            if (widget.amiibo.release != null)
              ...widget.amiibo.release!.entries.map((entry) {
                String regionName = '';
                switch (entry.key) {
                  case 'au':
                    regionName = 'Australia';
                    break;
                  case 'eu':
                    regionName = 'Europe';
                    break;
                  case 'jp':
                    regionName = 'Japan';
                    break;
                  case 'na':
                    regionName = 'North America';
                    break;
                  default:
                    regionName = entry.key.toUpperCase();
                }
                return _buildDetailRow(regionName, _formatDate(entry.value));
              }).toList()
            else
              const Text('No release date information available.'),
          ],
        ),
      ),
    );
  }
}
