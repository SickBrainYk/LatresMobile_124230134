import 'package:flutter/material.dart';
import '../../../models/amiibo_model.dart';
import '../../../services/api_service.dart';
import '../details/detail_screen.dart';
import 'widgets/amiibo_list_item.dart';

class HomeScreen extends StatelessWidget {
  final AmiiboApiService apiService = AmiiboApiService();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nitendo Amiibo List'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Amiibo>>(
        future: apiService.fetchAmiiboList(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No Amiibo data found.'));
          } else {
            final amiiboList = snapshot.data!;
            return ListView.builder(
              itemCount: amiiboList.length,
              itemBuilder: (context, index) {
                final amiibo = amiiboList[index];
                return AmiiboListItem(
                  amiibo: amiibo,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(amiibo: amiibo),
                      ),
                    );
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
