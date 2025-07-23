import 'package:flutter/material.dart';
import 'package:conseil_orientation/widgets/adaptive_image.dart';

class JobFormationsScreen extends StatelessWidget {
  final String jobName;
  final List<String> formations;
  
  const JobFormationsScreen({
    Key? key,
    required this.jobName,
    required this.formations,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // En-tête avec image
          SliverAppBar(
            expandedHeight: 180.0,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Formations',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(1, 1),
                      blurRadius: 3.0,
                      color: Colors.black45,
                    ),
                  ],
                ),
              ),
              background: AdaptiveImage(
                imageUrl: 'assets/images/formations.jpg', // Image par défaut pour les formations
                fit: BoxFit.cover,
                placeholder: Container(
                  color: Colors.grey[200],
                  child: Center(child: CircularProgressIndicator()),
                ),
                errorWidget: Container(
                  color: Colors.grey[200],
                  child: Icon(Icons.school, size: 64, color: Colors.grey[400]),
                ),
              ),
            ),
          ),
          
          // Contenu
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pour devenir $jobName, voici les formations recommandées :',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBox(height: 24),
                ],
              ),
            ),
          ),
          
          // Liste des formations
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    leading: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.school,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    title: Text(
                      formations[index],
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    subtitle: Text(
                      'Niveau ${index + 1} - ${_getLevelName(index)}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // Action pour voir les détails de la formation
                    },
                  ),
                );
              },
              childCount: formations.length,
            ),
          ),
          
          // Espace en bas pour éviter que le dernier élément ne soit caché par la barre de navigation
          SliverToBoxAdapter(
            child: SizedBox(height: 20),
          ),
        ],
      ),
    );
  }
  
  String _getLevelName(int index) {
    switch (index) {
      case 0: return 'Bac+2';
      case 1: return 'Bac+3';
      case 2: return 'Bac+5';
      default: return 'Bac+${index + 2}';
    }
  }
}
